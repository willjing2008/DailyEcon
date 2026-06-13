import Foundation
import AuthenticationServices
import SwiftUI
import UIKit

// MARK: - Auth Provider

enum AuthProvider: String, Codable {
    case email
    case apple
    case google
}

// MARK: - User Model

struct AuthenticatedUser: Codable {
    let id: String
    let email: String?
    let fullName: String?
    let provider: AuthProvider
    let createdAt: Date
    var lastLoginAt: Date

    init(id: String, email: String?, fullName: String?, provider: AuthProvider) {
        self.id = id
        self.email = email
        self.fullName = fullName
        self.provider = provider
        self.createdAt = Date()
        self.lastLoginAt = Date()
    }
}

// MARK: - Stored Credentials (for email login)

struct StoredCredentials: Codable {
    let email: String
    let passwordHash: String
    let userId: String
}

// MARK: - Auth Errors

enum AuthError: LocalizedError {
    case invalidCredentials
    case emailAlreadyExists
    case userNotFound
    case weakPassword
    case invalidEmail
    case networkError
    case requiresRecentLogin
    case serviceUnavailable
    case tooManyRequests
    case cancelled
    case unknown

    var errorDescription: String? {
        switch self {
        case .invalidCredentials:
            return "Invalid email or password. Please check your credentials and try again."
        case .emailAlreadyExists:
            return "An account with this email already exists. Try signing in instead."
        case .userNotFound:
            return "No account found with this email. Please check or create a new account."
        case .weakPassword:
            return "Password must be at least 6 characters long."
        case .invalidEmail:
            return "Please enter a valid email address."
        case .networkError:
            return "Unable to connect. Please check your internet connection and try again."
        case .requiresRecentLogin:
            return "For security, please sign in again to complete this action."
        case .serviceUnavailable:
            return "Service temporarily unavailable. Please try again later."
        case .tooManyRequests:
            return "Too many attempts. Please wait a moment and try again."
        case .cancelled:
            return "Sign in was cancelled."
        case .unknown:
            return "Something went wrong. Please try again."
        }
    }
}

// MARK: - Authentication Service

@MainActor
class AuthenticationService: ObservableObject {
    static let shared = AuthenticationService()

    @Published var currentUser: AuthenticatedUser?
    @Published var isAuthenticated: Bool = false
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    private let userDefaultsKey = "authenticatedUser"
    private let credentialsKey = "storedCredentials"
    private let appleUserCachePrefix = "appleUser_"

    init() {
        loadUser()
    }

    // MARK: - User Persistence

    private func saveUser(_ user: AuthenticatedUser) {
        currentUser = user
        isAuthenticated = true

        if let encoded = try? JSONEncoder().encode(user) {
            UserDefaults.standard.set(encoded, forKey: userDefaultsKey)
        }

        // Also save to shared container for widgets
        if let sharedDefaults = UserDefaults(suiteName: "group.com.dailyecon.shared"),
           let encoded = try? JSONEncoder().encode(user) {
            sharedDefaults.set(encoded, forKey: userDefaultsKey)
        }
    }

    private func loadUser() {
        if let data = UserDefaults.standard.data(forKey: userDefaultsKey),
           let user = try? JSONDecoder().decode(AuthenticatedUser.self, from: data) {
            currentUser = user
            isAuthenticated = true
        }
    }

    func signOut() {
        currentUser = nil
        isAuthenticated = false
        errorMessage = nil
        UserDefaults.standard.removeObject(forKey: userDefaultsKey)

        // Clear from shared container
        if let sharedDefaults = UserDefaults(suiteName: "group.com.dailyecon.shared") {
            sharedDefaults.removeObject(forKey: userDefaultsKey)
        }
    }

    // MARK: - Email/Password Authentication

    func signUpWithEmail(email: String, password: String, fullName: String) async throws {
        isLoading = true
        errorMessage = nil

        defer { isLoading = false }

        // Validate email
        guard isValidEmail(email) else {
            throw AuthError.invalidEmail
        }

        // Validate password
        guard password.count >= 6 else {
            throw AuthError.weakPassword
        }

        // Check if email already exists
        let existingCredentials = getStoredCredentials()
        if existingCredentials.contains(where: { $0.email.lowercased() == email.lowercased() }) {
            throw AuthError.emailAlreadyExists
        }

        // Simulate network delay
        try await Task.sleep(nanoseconds: 1_000_000_000)

        // Create user
        let userId = UUID().uuidString
        let passwordHash = hashPassword(password)

        // Store credentials
        let credentials = StoredCredentials(email: email.lowercased(), passwordHash: passwordHash, userId: userId)
        var allCredentials = existingCredentials
        allCredentials.append(credentials)
        saveCredentials(allCredentials)

        // Create and save user
        let user = AuthenticatedUser(
            id: userId,
            email: email,
            fullName: fullName.isEmpty ? nil : fullName,
            provider: .email
        )

        saveUser(user)
    }

    func signInWithEmail(email: String, password: String) async throws {
        isLoading = true
        errorMessage = nil

        defer { isLoading = false }

        // Validate email
        guard isValidEmail(email) else {
            throw AuthError.invalidEmail
        }

        // Simulate network delay
        try await Task.sleep(nanoseconds: 1_000_000_000)

        // Find credentials
        let credentials = getStoredCredentials()
        guard let storedCred = credentials.first(where: { $0.email.lowercased() == email.lowercased() }) else {
            throw AuthError.userNotFound
        }

        // Verify password
        guard storedCred.passwordHash == hashPassword(password) else {
            throw AuthError.invalidCredentials
        }

        // Create user session
        var user = AuthenticatedUser(
            id: storedCred.userId,
            email: email,
            fullName: UserDefaults.standard.string(forKey: "userName_\(storedCred.userId)"),
            provider: .email
        )
        user.lastLoginAt = Date()

        saveUser(user)
    }

    // MARK: - Apple Sign In

    func handleAppleSignIn(result: Result<ASAuthorization, Error>) {
        isLoading = true
        errorMessage = nil

        switch result {
        case .success(let authorization):
            if let appleIDCredential = authorization.credential as? ASAuthorizationAppleIDCredential {
                let userID = appleIDCredential.user

                // Get name (only available on first sign-in)
                var fullName: String?
                if let nameComponents = appleIDCredential.fullName {
                    let givenName = nameComponents.givenName ?? ""
                    let familyName = nameComponents.familyName ?? ""
                    let name = "\(givenName) \(familyName)".trimmingCharacters(in: .whitespaces)
                    if !name.isEmpty {
                        fullName = name
                        // Cache for future sign-ins
                        UserDefaults.standard.set(name, forKey: "\(appleUserCachePrefix)name_\(userID)")
                    }
                }

                // Get email (only available on first sign-in)
                let email = appleIDCredential.email
                if let e = email {
                    UserDefaults.standard.set(e, forKey: "\(appleUserCachePrefix)email_\(userID)")
                }

                // Use cached values if not provided
                let cachedName = UserDefaults.standard.string(forKey: "\(appleUserCachePrefix)name_\(userID)")
                let cachedEmail = UserDefaults.standard.string(forKey: "\(appleUserCachePrefix)email_\(userID)")

                let finalName = fullName ?? cachedName ?? "Apple User"
                let finalEmail = email ?? cachedEmail

                let user = AuthenticatedUser(
                    id: userID,
                    email: finalEmail,
                    fullName: finalName,
                    provider: .apple
                )

                saveUser(user)
            }

        case .failure(let error):
            if let authError = error as? ASAuthorizationError {
                if authError.code == .canceled {
                    // User canceled, don't show error
                    break
                } else if authError.code == .failed {
                    errorMessage = "Sign in failed. Please check your Apple ID settings and try again."
                } else if authError.code == .invalidResponse {
                    errorMessage = "Could not verify your Apple ID. Please try again."
                } else if authError.code == .notHandled {
                    errorMessage = "Sign in could not be completed. Please try again."
                } else {
                    errorMessage = "Something went wrong. Please try again."
                }
            } else {
                errorMessage = "Could not connect to Apple. Please check your internet and try again."
            }
        }

        isLoading = false
    }

    // MARK: - Google Sign In

    func signInWithGoogle(userID: String, email: String?, fullName: String?) {
        isLoading = true
        errorMessage = nil

        let user = AuthenticatedUser(
            id: userID,
            email: email,
            fullName: fullName ?? "Google User",
            provider: .google
        )

        saveUser(user)
        isLoading = false
    }

    // MARK: - Password Reset

    func sendPasswordReset(email: String) async throws {
        isLoading = true
        errorMessage = nil

        defer { isLoading = false }

        guard isValidEmail(email) else {
            throw AuthError.invalidEmail
        }

        // Check if user exists
        let credentials = getStoredCredentials()
        guard credentials.contains(where: { $0.email.lowercased() == email.lowercased() }) else {
            throw AuthError.userNotFound
        }

        // Simulate sending email
        try await Task.sleep(nanoseconds: 1_500_000_000)

        // In a real app, this would send an email
        // For now, just simulate success
    }

    // MARK: - Helpers

    private func isValidEmail(_ email: String) -> Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        return emailPredicate.evaluate(with: email)
    }

    private func hashPassword(_ password: String) -> String {
        // In production, use proper hashing (bcrypt, etc.)
        // This is a simple hash for demonstration
        var hash = 0
        for char in password.unicodeScalars {
            hash = 31 &* hash &+ Int(char.value)
        }
        return String(format: "%08x", hash)
    }

    private func getStoredCredentials() -> [StoredCredentials] {
        guard let data = UserDefaults.standard.data(forKey: credentialsKey),
              let credentials = try? JSONDecoder().decode([StoredCredentials].self, from: data) else {
            return []
        }
        return credentials
    }

    private func saveCredentials(_ credentials: [StoredCredentials]) {
        if let encoded = try? JSONEncoder().encode(credentials) {
            UserDefaults.standard.set(encoded, forKey: credentialsKey)
        }
    }
}

// MARK: - Apple Sign In Button Coordinator

struct SignInWithAppleButtonViewRepresentable: UIViewRepresentable {
    let type: ASAuthorizationAppleIDButton.ButtonType
    let style: ASAuthorizationAppleIDButton.Style

    func makeUIView(context: Context) -> ASAuthorizationAppleIDButton {
        ASAuthorizationAppleIDButton(type: type, style: style)
    }

    func updateUIView(_ uiView: ASAuthorizationAppleIDButton, context: Context) {}
}
