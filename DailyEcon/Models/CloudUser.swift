import Foundation

// Note: AuthProvider and AuthenticatedUser are defined in AuthenticationService.swift
// SharedDataManager is in Shared/SharedDataManager.swift

/// Cloud-compatible user model for Firestore
struct CloudUser: Codable, Identifiable {
    let id: String
    var email: String?
    var fullName: String?
    var provider: String  // "email", "apple", "google"
    var createdAt: Date
    var lastLoginAt: Date

    init(id: String, email: String?, fullName: String?, provider: String) {
        self.id = id
        self.email = email
        self.fullName = fullName
        self.provider = provider
        self.createdAt = Date()
        self.lastLoginAt = Date()
    }

    /// Convert from Firebase Auth user
    init(firebaseUserId: String, email: String?, displayName: String?, provider: AuthProvider) {
        self.id = firebaseUserId
        self.email = email
        self.fullName = displayName
        self.provider = provider.rawValue
        self.createdAt = Date()
        self.lastLoginAt = Date()
    }

    /// Convert to AuthenticatedUser for compatibility
    func toAuthenticatedUser() -> AuthenticatedUser {
        let authProvider: AuthProvider
        switch provider {
        case "apple": authProvider = .apple
        case "google": authProvider = .google
        default: authProvider = .email
        }

        var user = AuthenticatedUser(
            id: id,
            email: email,
            fullName: fullName,
            provider: authProvider
        )
        return user
    }
}

/// User progress data stored in Firestore
struct UserProgress: Codable {
    var currentStreak: Int
    var lastReadDate: Date?
    var factsReadToday: Int
    var totalFactsRead: Int
    var updatedAt: Date

    init() {
        self.currentStreak = 0
        self.lastReadDate = nil
        self.factsReadToday = 0
        self.totalFactsRead = 0
        self.updatedAt = Date()
    }

    init(currentStreak: Int, lastReadDate: Date?, factsReadToday: Int, totalFactsRead: Int) {
        self.currentStreak = currentStreak
        self.lastReadDate = lastReadDate
        self.factsReadToday = factsReadToday
        self.totalFactsRead = totalFactsRead
        self.updatedAt = Date()
    }

    /// Create from local SharedDataManager data
    static func fromLocal() -> UserProgress {
        let manager = SharedDataManager.shared
        return UserProgress(
            currentStreak: manager.currentStreak,
            lastReadDate: manager.lastReadDate,
            factsReadToday: manager.factsReadToday,
            totalFactsRead: manager.totalFactsRead
        )
    }

    /// Apply to local SharedDataManager
    func applyToLocal() {
        let manager = SharedDataManager.shared
        manager.currentStreak = currentStreak
        manager.lastReadDate = lastReadDate
        manager.factsReadToday = factsReadToday
        manager.totalFactsRead = totalFactsRead
    }
}

/// Favorite fact reference stored in Firestore
struct FavoriteFact: Codable, Identifiable {
    let id: String  // factId
    let addedAt: Date

    init(factId: String) {
        self.id = factId
        self.addedAt = Date()
    }
}
