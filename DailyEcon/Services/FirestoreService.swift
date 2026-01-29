import Foundation
import Firebase
import FirebaseFirestore

/// Handles all Firestore cloud database operations
class FirestoreService {
    static let shared = FirestoreService()

    private var db: Firestore {
        FirebaseService.shared.db
    }

    // Collection names
    private let usersCollection = "users"
    private let progressCollection = "userProgress"
    private let favoritesCollection = "userFavorites"

    private init() {}

    // MARK: - User Profile

    /// Save user profile to Firestore
    func saveUserProfile(_ user: CloudUser) async throws {
        let data: [String: Any] = [
            "email": user.email ?? NSNull(),
            "fullName": user.fullName ?? NSNull(),
            "provider": user.provider,
            "createdAt": Timestamp(date: user.createdAt),
            "lastLoginAt": Timestamp(date: user.lastLoginAt)
        ]

        try await db.collection(usersCollection)
            .document(user.id)
            .setData(data, merge: true)
    }

    /// Get user profile from Firestore
    func getUserProfile(userId: String) async throws -> CloudUser? {
        let document = try await db.collection(usersCollection)
            .document(userId)
            .getDocument()

        guard document.exists, let data = document.data() else {
            return nil
        }

        let createdAt: Date
        if let timestamp = data["createdAt"] as? Timestamp {
            createdAt = timestamp.dateValue()
        } else {
            createdAt = Date()
        }

        let lastLoginAt: Date
        if let timestamp = data["lastLoginAt"] as? Timestamp {
            lastLoginAt = timestamp.dateValue()
        } else {
            lastLoginAt = Date()
        }

        var user = CloudUser(
            id: userId,
            email: data["email"] as? String,
            fullName: data["fullName"] as? String,
            provider: data["provider"] as? String ?? "email"
        )
        return user
    }

    /// Update last login timestamp
    func updateLastLogin(userId: String) async throws {
        try await db.collection(usersCollection)
            .document(userId)
            .updateData(["lastLoginAt": Timestamp(date: Date())])
    }

    /// Update user profile fields
    func updateUserProfile(userId: String, fullName: String?, email: String?) async throws {
        var data: [String: Any] = [:]
        if let fullName = fullName {
            data["fullName"] = fullName
        }
        if let email = email {
            data["email"] = email
        }
        if !data.isEmpty {
            try await db.collection(usersCollection)
                .document(userId)
                .updateData(data)
        }
    }

    // MARK: - User Progress

    /// Save user progress to Firestore
    func saveProgress(_ progress: UserProgress, userId: String) async throws {
        var data: [String: Any] = [
            "currentStreak": progress.currentStreak,
            "factsReadToday": progress.factsReadToday,
            "totalFactsRead": progress.totalFactsRead,
            "updatedAt": Timestamp(date: Date())
        ]

        if let lastReadDate = progress.lastReadDate {
            data["lastReadDate"] = Timestamp(date: lastReadDate)
        } else {
            data["lastReadDate"] = NSNull()
        }

        try await db.collection(progressCollection)
            .document(userId)
            .setData(data, merge: true)
    }

    /// Get user progress from Firestore
    func getProgress(userId: String) async throws -> UserProgress? {
        let document = try await db.collection(progressCollection)
            .document(userId)
            .getDocument()

        guard document.exists, let data = document.data() else {
            return nil
        }

        let lastReadDate: Date?
        if let timestamp = data["lastReadDate"] as? Timestamp {
            lastReadDate = timestamp.dateValue()
        } else {
            lastReadDate = nil
        }

        return UserProgress(
            currentStreak: data["currentStreak"] as? Int ?? 0,
            lastReadDate: lastReadDate,
            factsReadToday: data["factsReadToday"] as? Int ?? 0,
            totalFactsRead: data["totalFactsRead"] as? Int ?? 0
        )
    }

    // MARK: - Favorites

    /// Add a favorite fact for user
    func addFavorite(userId: String, factId: String) async throws {
        let data: [String: Any] = [
            "factId": factId,
            "addedAt": Timestamp(date: Date())
        ]

        try await db.collection(favoritesCollection)
            .document(userId)
            .collection("facts")
            .document(factId)
            .setData(data)
    }

    /// Remove a favorite fact for user
    func removeFavorite(userId: String, factId: String) async throws {
        try await db.collection(favoritesCollection)
            .document(userId)
            .collection("facts")
            .document(factId)
            .delete()
    }

    /// Get all favorite fact IDs for user
    func getFavorites(userId: String) async throws -> [String] {
        let snapshot = try await db.collection(favoritesCollection)
            .document(userId)
            .collection("facts")
            .getDocuments()

        return snapshot.documents.map { $0.documentID }
    }

    /// Sync all favorites from array (batch write)
    func syncFavorites(userId: String, factIds: [String]) async throws {
        let batch = db.batch()
        let factsRef = db.collection(favoritesCollection)
            .document(userId)
            .collection("facts")

        // First, delete all existing
        let existingDocs = try await factsRef.getDocuments()
        for doc in existingDocs.documents {
            batch.deleteDocument(doc.reference)
        }

        // Then add all from array
        for factId in factIds {
            let docRef = factsRef.document(factId)
            batch.setData([
                "factId": factId,
                "addedAt": Timestamp(date: Date())
            ], forDocument: docRef)
        }

        try await batch.commit()
    }

    // MARK: - Delete User Data

    /// Delete all user data (for account deletion) - Required by App Store
    func deleteUserData(userId: String) async throws {
        // Delete favorites subcollection
        let favoritesSnapshot = try await db.collection(favoritesCollection)
            .document(userId)
            .collection("facts")
            .getDocuments()

        let batch = db.batch()

        for doc in favoritesSnapshot.documents {
            batch.deleteDocument(doc.reference)
        }

        // Delete main documents
        batch.deleteDocument(db.collection(usersCollection).document(userId))
        batch.deleteDocument(db.collection(progressCollection).document(userId))
        batch.deleteDocument(db.collection(favoritesCollection).document(userId))

        try await batch.commit()
    }
}

// MARK: - Firestore Security Rules
/*
 Deploy these rules to Firebase Console > Firestore > Rules:

 rules_version = '2';
 service cloud.firestore {
   match /databases/{database}/documents {
     // Users can only read/write their own data
     match /users/{userId} {
       allow read, write: if request.auth != null && request.auth.uid == userId;
     }

     match /userProgress/{userId} {
       allow read, write: if request.auth != null && request.auth.uid == userId;
     }

     match /userFavorites/{userId}/{document=**} {
       allow read, write: if request.auth != null && request.auth.uid == userId;
     }
   }
 }
*/
