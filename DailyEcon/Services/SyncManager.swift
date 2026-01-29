import Foundation
import WidgetKit
import Combine
import FirebaseAuth

/// Manages synchronization between local cache and Firestore cloud storage
/// Implements offline-first approach: local reads/writes are immediate,
/// cloud sync happens in background
@MainActor
class SyncManager {
    static let shared = SyncManager()

    private let firestoreService = FirestoreService.shared
    private let localManager = SharedDataManager.shared

    private var syncDebounceTimer: Timer?
    private let syncDebounceInterval: TimeInterval = 30 // seconds

    private var cancellables = Set<AnyCancellable>()

    private init() {}

    // MARK: - Initial Sync on Login

    /// Called when user signs in - sync cloud data to local
    func syncOnLogin() async {
        guard let userId = getCurrentUserId() else { return }

        do {
            // Get cloud progress
            if let cloudProgress = try await firestoreService.getProgress(userId: userId) {
                let localProgress = UserProgress.fromLocal()

                // Resolve conflicts - most recent wins
                let resolvedProgress = resolveProgressConflict(local: localProgress, cloud: cloudProgress)
                resolvedProgress.applyToLocal()

                // If local was more recent, push to cloud
                if localProgress.updatedAt > cloudProgress.updatedAt {
                    try await firestoreService.saveProgress(localProgress, userId: userId)
                }
            } else {
                // No cloud data - push local to cloud
                let localProgress = UserProgress.fromLocal()
                try await firestoreService.saveProgress(localProgress, userId: userId)
            }

            // Sync favorites
            await syncFavoritesOnLogin(userId: userId)

            // Refresh widgets
            WidgetCenter.shared.reloadAllTimelines()

        } catch {
            print("[SyncManager] syncOnLogin error: \(error)")
        }
    }

    private func syncFavoritesOnLogin(userId: String) async {
        do {
            let cloudFavorites = try await firestoreService.getFavorites(userId: userId)
            let localFavorites = localManager.favoriteFactIds

            // Merge: union of both sets
            let merged = Set(cloudFavorites).union(Set(localFavorites))
            let mergedArray = Array(merged)

            // Update local
            localManager.favoriteFactIds = mergedArray

            // Update cloud if there were local favorites not in cloud
            if Set(localFavorites).subtracting(Set(cloudFavorites)).count > 0 {
                try await firestoreService.syncFavorites(userId: userId, factIds: mergedArray)
            }
        } catch {
            print("[SyncManager] syncFavoritesOnLogin error: \(error)")
        }
    }

    // MARK: - Progress Sync

    /// Called when user reads a fact - debounced sync to cloud
    func recordFactReadAndSync() {
        // Immediate local update
        localManager.recordFactRead()

        // Debounced cloud sync
        syncDebounceTimer?.invalidate()
        syncDebounceTimer = Timer.scheduledTimer(withTimeInterval: syncDebounceInterval, repeats: false) { [weak self] _ in
            Task { @MainActor in
                await self?.syncProgressToCloud()
            }
        }
    }

    /// Force immediate sync of progress to cloud
    func syncProgressToCloud() async {
        guard let userId = getCurrentUserId() else { return }

        let localProgress = UserProgress.fromLocal()

        do {
            try await firestoreService.saveProgress(localProgress, userId: userId)
            print("[SyncManager] Progress synced to cloud")
        } catch {
            print("[SyncManager] syncProgressToCloud error: \(error)")
        }
    }

    // MARK: - Favorites Sync

    /// Add favorite - immediate local and background cloud sync
    func addFavorite(factId: String) async {
        // Immediate local
        localManager.addFavorite(factId: factId)

        // Background cloud sync
        guard let userId = getCurrentUserId() else { return }

        do {
            try await firestoreService.addFavorite(userId: userId, factId: factId)
            print("[SyncManager] Favorite added to cloud")
        } catch {
            print("[SyncManager] addFavorite cloud error: \(error)")
        }
    }

    /// Remove favorite - immediate local and background cloud sync
    func removeFavorite(factId: String) async {
        // Immediate local
        localManager.removeFavorite(factId: factId)

        // Background cloud sync
        guard let userId = getCurrentUserId() else { return }

        do {
            try await firestoreService.removeFavorite(userId: userId, factId: factId)
            print("[SyncManager] Favorite removed from cloud")
        } catch {
            print("[SyncManager] removeFavorite cloud error: \(error)")
        }
    }

    // MARK: - Conflict Resolution

    /// Resolve progress conflicts - most recent timestamp wins
    private func resolveProgressConflict(local: UserProgress, cloud: UserProgress) -> UserProgress {
        if local.updatedAt > cloud.updatedAt {
            return local
        } else {
            return cloud
        }
    }

    // MARK: - App Lifecycle

    /// Call when app enters foreground - check for cloud updates
    func appDidEnterForeground() async {
        guard let userId = getCurrentUserId() else { return }

        do {
            if let cloudProgress = try await firestoreService.getProgress(userId: userId) {
                let localProgress = UserProgress.fromLocal()

                if cloudProgress.updatedAt > localProgress.updatedAt {
                    cloudProgress.applyToLocal()
                    WidgetCenter.shared.reloadAllTimelines()
                    print("[SyncManager] Applied newer cloud data to local")
                }
            }
        } catch {
            print("[SyncManager] appDidEnterForeground sync error: \(error)")
        }
    }

    /// Call when app enters background - final sync
    func appWillEnterBackground() async {
        syncDebounceTimer?.invalidate()
        await syncProgressToCloud()
    }

    // MARK: - Helpers

    private func getCurrentUserId() -> String? {
        return Auth.auth().currentUser?.uid
    }
}

// MARK: - Migration Helper

extension SyncManager {
    /// Migrate existing local user data to cloud on first sign-in
    func migrateLocalDataToCloud(userId: String) async throws {
        let progress = UserProgress.fromLocal()
        let favorites = localManager.favoriteFactIds

        try await firestoreService.saveProgress(progress, userId: userId)

        for factId in favorites {
            try await firestoreService.addFavorite(userId: userId, factId: factId)
        }

        print("[SyncManager] Local data migrated to cloud for user: \(userId)")
    }

    /// Check if local data exists (for migration prompt)
    var hasLocalData: Bool {
        localManager.totalFactsRead > 0 || !localManager.favoriteFactIds.isEmpty
    }
}
