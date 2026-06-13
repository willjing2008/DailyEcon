import Foundation
import AuthenticationServices
import SwiftUI
import Firebase
import FirebaseAuth
import GoogleSignIn

/// Firebase-backed authentication service
/// Replaces local AuthenticationService with cloud authentication
@MainActor
class FirebaseAuthService: ObservableObject {
    static let shared = FirebaseAuthService()

    @Published var currentUser: CloudUser?
    @Published var isAuthenticated: Bool = false
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    private var auth: Auth {
        FirebaseService.shared.auth
    }

    private let firestoreService = FirestoreService.shared
    private let syncManager = SyncManager.shared

    private var authStateListener: AuthStateDidChangeListenerHandle?

    private init() {
        setupAuthStateListener()
    }

    // Note: No deinit needed - this is a singleton that lives for app lifetime

    // MARK: - Auth State Listener

    private func setupAuthStateListener() {
        authStateListener = auth.addStateDidChangeListener { [weak self] _, user in
            Task { @MainActor in
                if let firebaseUser = user {
                    await self?.handleSignedInUser(firebaseUser)
                } else {
                    self?.currentUser = nil
                    self?.isAuthenticated = false
                }
            }
        }
    }

    private func handleSignedInUser(_ firebaseUser: User) async {
        do {
            if let cloudUser = try await firestoreService.getUserProfile(userId: firebaseUser.uid) {
                currentUser = cloudUser
            } else {
                // First time sign in - create profile
                let provider = determineProvider(firebaseUser)
                let newUser = CloudUser(
                    firebaseUserId: firebaseUser.uid,
                    email: firebaseUser.email,
                    displayName: firebaseUser.displayName,
                    provider: provider
                )
                try await firestoreService.saveUserProfile(newUser)
                currentUser = newUser
            }
            isAuthenticated = true

            // Sync data from cloud
            await syncManager.syncOnLogin()
        } catch {
            errorMessage = "Failed to load user profile: \(error.localizedDescription)"
        }
    }

    private func determineProvider(_ user: User) -> AuthProvider {
        guard let providerData = user.providerData.first else { return .email }

        switch providerData.providerID {
        case "apple.com": return .apple
        case "google.com": return .google
        default: return .email
        }
    }

    // MARK: - Email/Password Authentication

    func signUpWithEmail(email: String, password: String, fullName: String) async throws {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        guard isValidEmail(email) else {
            throw AuthError.invalidEmail
        }
        guard password.count >= 6 else {
            throw AuthError.weakPassword
        }

        do {
            let authResult = try await auth.createUser(withEmail: email, password: password)

            // Update display name
            let changeRequest = authResult.user.createProfileChangeRequest()
            changeRequest.displayName = fullName
            try await changeRequest.commitChanges()

            // Create Firestore user profile
            let cloudUser = CloudUser(
                firebaseUserId: authResult.user.uid,
                email: email,
                displayName: fullName,
                provider: .email
            )
            try await firestoreService.saveUserProfile(cloudUser)

            // Initialize empty progress
            let progress = UserProgress()
            try await firestoreService.saveProgress(progress, userId: authResult.user.uid)

            // Send email verification
            try await authResult.user.sendEmailVerification()

            currentUser = cloudUser
            isAuthenticated = true
        } catch let error as NSError {
            throw mapFirebaseError(error)
        }
    }

    func signInWithEmail(email: String, password: String) async throws {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        guard isValidEmail(email) else {
            throw AuthError.invalidEmail
        }

        do {
            let _ = try await auth.signIn(withEmail: email, password: password)
            // Auth state listener will handle the rest
        } catch let error as NSError {
            throw mapFirebaseError(error)
        }
    }

    // MARK: - Apple Sign In

    func handleAppleSignIn(result: Result<ASAuthorization, Error>) {
        isLoading = true
        errorMessage = nil

        Task {
            defer { isLoading = false }

            switch result {
            case .success(let authorization):
                guard let appleIDCredential = authorization.credential as? ASAuthorizationAppleIDCredential else {
                    errorMessage = "Invalid Apple credential"
                    return
                }

                guard let identityToken = appleIDCredential.identityToken,
                      let tokenString = String(data: identityToken, encoding: .utf8) else {
                    errorMessage = "Unable to get identity token"
                    return
                }

                // Create Firebase credential
                let credential = OAuthProvider.appleCredential(
                    withIDToken: tokenString,
                    rawNonce: nil,
                    fullName: appleIDCredential.fullName
                )

                do {
                    let authResult = try await auth.signIn(with: credential)

                    // If first sign-in, update display name from Apple
                    if let fullName = appleIDCredential.fullName {
                        let name = [fullName.givenName, fullName.familyName]
                            .compactMap { $0 }
                            .joined(separator: " ")

                        if !name.isEmpty && authResult.user.displayName == nil {
                            let changeRequest = authResult.user.createProfileChangeRequest()
                            changeRequest.displayName = name
                            try await changeRequest.commitChanges()
                        }
                    }
                    // Auth state listener handles the rest
                } catch let error as NSError {
                    errorMessage = mapFirebaseError(error).localizedDescription
                }

            case .failure(let error):
                if let authError = error as? ASAuthorizationError {
                    switch authError.code {
                    case .canceled:
                        // User canceled, don't show error
                        return
                    case .failed:
                        errorMessage = "Sign in failed. Please check your Apple ID settings and try again."
                    case .invalidResponse:
                        errorMessage = "Could not verify your Apple ID. Please try again."
                    case .notHandled:
                        errorMessage = "Sign in could not be completed. Please try again."
                    default:
                        errorMessage = "Something went wrong. Please try again."
                    }
                } else {
                    errorMessage = "Could not connect to Apple. Please check your internet and try again."
                }
            }
        }
    }

    // MARK: - Google Sign In

    func signInWithGoogle() async throws {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        guard let clientID = FirebaseApp.app()?.options.clientID else {
            throw AuthError.unknown
        }

        let config = GIDConfiguration(clientID: clientID)
        GIDSignIn.sharedInstance.configuration = config

        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let rootViewController = windowScene.windows.first?.rootViewController else {
            throw AuthError.unknown
        }

        do {
            let result = try await GIDSignIn.sharedInstance.signIn(withPresenting: rootViewController)
            guard let idToken = result.user.idToken?.tokenString else {
                throw AuthError.unknown
            }

            let credential = GoogleAuthProvider.credential(
                withIDToken: idToken,
                accessToken: result.user.accessToken.tokenString
            )

            try await auth.signIn(with: credential)
            // Auth state listener handles the rest
        } catch {
            let nsError = error as NSError
            if nsError.code == GIDSignInError.canceled.rawValue {
                // User canceled - don't throw error
                return
            }
            if nsError.code == GIDSignInError.hasNoAuthInKeychain.rawValue {
                throw AuthError.invalidCredentials
            }
            if nsError.code == GIDSignInError.EMM.rawValue {
                throw AuthError.serviceUnavailable
            }
            throw AuthError.networkError
        }
    }

    // MARK: - Sign Out

    func signOut() throws {
        do {
            try auth.signOut()
            GIDSignIn.sharedInstance.signOut()

            // Clear local data so next user starts fresh
            SharedDataManager.shared.resetAllData()

            currentUser = nil
            isAuthenticated = false
            errorMessage = nil
        } catch {
            errorMessage = "Failed to sign out"
            throw error
        }
    }

    // MARK: - Password Reset

    func sendPasswordReset(email: String) async throws {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        guard isValidEmail(email) else {
            throw AuthError.invalidEmail
        }

        do {
            try await auth.sendPasswordReset(withEmail: email)
        } catch let error as NSError {
            throw mapFirebaseError(error)
        }
    }

    // MARK: - Email Verification

    func sendEmailVerification() async throws {
        guard let user = auth.currentUser else {
            throw AuthError.userNotFound
        }
        try await user.sendEmailVerification()
    }

    var isEmailVerified: Bool {
        return auth.currentUser?.isEmailVerified ?? false
    }

    func reloadUser() async throws {
        try await auth.currentUser?.reload()
    }

    // MARK: - Account Deletion (Required by App Store)

    func deleteAccount() async throws {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        guard let user = auth.currentUser else {
            throw AuthError.userNotFound
        }

        do {
            // Delete user data from Firestore first
            try await firestoreService.deleteUserData(userId: user.uid)

            // Clear local data
            SharedDataManager.shared.currentStreak = 0
            SharedDataManager.shared.totalFactsRead = 0
            SharedDataManager.shared.factsReadToday = 0
            SharedDataManager.shared.lastReadDate = nil
            SharedDataManager.shared.favoriteFactIds = []

            // Delete Firebase Auth account
            try await user.delete()

            currentUser = nil
            isAuthenticated = false
        } catch let error as NSError {
            // If requires recent login, throw specific error
            if error.code == AuthErrorCode.requiresRecentLogin.rawValue {
                throw AuthError.requiresRecentLogin
            }
            throw mapFirebaseError(error)
        }
    }

    // MARK: - Re-authentication (needed before sensitive operations)

    func reauthenticate(email: String, password: String) async throws {
        guard let user = auth.currentUser else {
            throw AuthError.userNotFound
        }

        let credential = EmailAuthProvider.credential(withEmail: email, password: password)
        try await user.reauthenticate(with: credential)
    }

    // MARK: - Update Profile

    func updateDisplayName(_ name: String) async throws {
        guard let user = auth.currentUser else {
            throw AuthError.userNotFound
        }

        let changeRequest = user.createProfileChangeRequest()
        changeRequest.displayName = name
        try await changeRequest.commitChanges()

        // Update Firestore
        try await firestoreService.updateUserProfile(userId: user.uid, fullName: name, email: nil)

        // Update local
        if var current = currentUser {
            current.fullName = name
            currentUser = current
        }
    }

    // MARK: - Helpers

    private func isValidEmail(_ email: String) -> Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        return emailPredicate.evaluate(with: email)
    }

    private func mapFirebaseError(_ error: NSError) -> AuthError {
        switch error.code {
        case AuthErrorCode.emailAlreadyInUse.rawValue:
            return .emailAlreadyExists
        case AuthErrorCode.invalidEmail.rawValue:
            return .invalidEmail
        case AuthErrorCode.weakPassword.rawValue:
            return .weakPassword
        case AuthErrorCode.userNotFound.rawValue:
            return .userNotFound
        case AuthErrorCode.wrongPassword.rawValue:
            return .invalidCredentials
        case AuthErrorCode.invalidCredential.rawValue:
            return .invalidCredentials
        case AuthErrorCode.networkError.rawValue:
            return .networkError
        case AuthErrorCode.requiresRecentLogin.rawValue:
            return .requiresRecentLogin
        case AuthErrorCode.tooManyRequests.rawValue:
            return .tooManyRequests
        case AuthErrorCode.userDisabled.rawValue:
            return .serviceUnavailable
        case AuthErrorCode.operationNotAllowed.rawValue:
            return .serviceUnavailable
        default:
            return .unknown
        }
    }
}
