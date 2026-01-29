import Foundation
import Firebase
import FirebaseAuth
import FirebaseFirestore

/// Central Firebase service for initialization and shared instances
class FirebaseService {
    static let shared = FirebaseService()

    let db: Firestore
    let auth: Auth

    private init() {
        self.db = Firestore.firestore()
        self.auth = Auth.auth()
    }

    /// Configure Firebase - call this in App's init
    static func configure() {
        guard FirebaseApp.app() == nil else {
            print("[FirebaseService] Firebase already configured")
            return
        }
        FirebaseApp.configure()
        print("[FirebaseService] Firebase configured successfully")
    }

    /// Check if Firebase is properly configured
    static var isConfigured: Bool {
        return FirebaseApp.app() != nil
    }

    /// Get current user ID if authenticated
    var currentUserId: String? {
        return auth.currentUser?.uid
    }

    /// Check if user is currently signed in
    var isSignedIn: Bool {
        return auth.currentUser != nil
    }
}
