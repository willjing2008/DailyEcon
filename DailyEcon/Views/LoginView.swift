import SwiftUI
import AuthenticationServices

struct LoginView: View {
    @Binding var isLoggedIn: Bool
    @ObservedObject private var authService = FirebaseAuthService.shared
    @Environment(\.dismiss) private var dismiss

    @State private var email = ""
    @State private var password = ""
    @State private var fullName = ""
    @State private var isSignUp = false
    @State private var confirmPassword = ""
    @State private var showError = false
    @State private var errorMessage = ""
    @State private var showForgotPassword = false
    @State private var forgotPasswordEmail = ""
    @State private var showResetSuccess = false
    @FocusState private var focusedField: Field?

    enum Field {
        case fullName, email, password, confirmPassword
    }

    var body: some View {
        ZStack {
            // Background gradient matching app theme
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.1, green: 0.2, blue: 0.3),
                    Color(red: 0.15, green: 0.3, blue: 0.35)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 30) {
                    Spacer()
                        .frame(height: 40)

                    // Logo and Title
                    VStack(spacing: 16) {
                        ZStack {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        gradient: Gradient(colors: [
                                            Color(red: 0.2, green: 0.6, blue: 0.5),
                                            Color(red: 0.2, green: 0.5, blue: 0.6)
                                        ]),
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 100, height: 100)
                                .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 5)

                            Image(systemName: "chart.line.uptrend.xyaxis")
                                .font(.system(size: 44))
                                .foregroundColor(.white)
                        }

                        Text("Daily Econ")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)

                        Text("Your daily dose of economic wisdom")
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.7))
                    }
                    .padding(.bottom, 20)

                    // Login/SignUp Card
                    VStack(spacing: 24) {
                        // Toggle between Sign In and Sign Up
                        HStack(spacing: 0) {
                            Button(action: {
                                withAnimation { isSignUp = false }
                            }) {
                                Text("Sign In")
                                    .font(.headline)
                                    .foregroundColor(isSignUp ? .secondary : .white)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 12)
                                    .background(isSignUp ? Color.clear : Color(red: 0.2, green: 0.55, blue: 0.5))
                                    .cornerRadius(10)
                            }

                            Button(action: {
                                withAnimation { isSignUp = true }
                            }) {
                                Text("Sign Up")
                                    .font(.headline)
                                    .foregroundColor(isSignUp ? .white : .secondary)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 12)
                                    .background(isSignUp ? Color(red: 0.2, green: 0.55, blue: 0.5) : Color.clear)
                                    .cornerRadius(10)
                            }
                        }
                        .background(Color(.systemGray5))
                        .cornerRadius(10)

                        // Full Name Field (Sign Up only)
                        if isSignUp {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Full Name")
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                    .foregroundColor(.secondary)

                                HStack {
                                    Image(systemName: "person.fill")
                                        .foregroundColor(Color(red: 0.2, green: 0.55, blue: 0.5))
                                        .frame(width: 24)

                                    TextField("Enter your full name", text: $fullName)
                                        .textContentType(.name)
                                        .autocapitalization(.words)
                                        .focused($focusedField, equals: .fullName)
                                }
                                .padding()
                                .background(Color(.systemGray6))
                                .cornerRadius(12)
                            }
                            .transition(.opacity.combined(with: .move(edge: .top)))
                        }

                        // Email Field
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Email")
                                .font(.subheadline)
                                .fontWeight(.medium)
                                .foregroundColor(.secondary)

                            HStack {
                                Image(systemName: "envelope.fill")
                                    .foregroundColor(Color(red: 0.2, green: 0.55, blue: 0.5))
                                    .frame(width: 24)

                                TextField("Enter your email", text: $email)
                                    .textContentType(.emailAddress)
                                    .keyboardType(.emailAddress)
                                    .autocapitalization(.none)
                                    .focused($focusedField, equals: .email)
                            }
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(12)
                        }

                        // Password Field
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Password")
                                .font(.subheadline)
                                .fontWeight(.medium)
                                .foregroundColor(.secondary)

                            HStack {
                                Image(systemName: "lock.fill")
                                    .foregroundColor(Color(red: 0.2, green: 0.55, blue: 0.5))
                                    .frame(width: 24)

                                SecureField("Enter your password", text: $password)
                                    .textContentType(isSignUp ? .newPassword : .password)
                                    .focused($focusedField, equals: .password)
                            }
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(12)
                        }

                        // Confirm Password (Sign Up only)
                        if isSignUp {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Confirm Password")
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                    .foregroundColor(.secondary)

                                HStack {
                                    Image(systemName: "lock.shield.fill")
                                        .foregroundColor(Color(red: 0.2, green: 0.55, blue: 0.5))
                                        .frame(width: 24)

                                    SecureField("Confirm your password", text: $confirmPassword)
                                        .textContentType(.newPassword)
                                        .focused($focusedField, equals: .confirmPassword)
                                }
                                .padding()
                                .background(Color(.systemGray6))
                                .cornerRadius(12)
                            }
                            .transition(.opacity.combined(with: .move(edge: .top)))
                        }

                        // Forgot Password (Sign In only)
                        if !isSignUp {
                            HStack {
                                Spacer()
                                Button(action: {
                                    forgotPasswordEmail = email
                                    showForgotPassword = true
                                }) {
                                    Text("Forgot Password?")
                                        .font(.subheadline)
                                        .foregroundColor(Color(red: 0.2, green: 0.55, blue: 0.5))
                                }
                            }
                        }

                        // Main Action Button
                        Button(action: handleEmailAuthentication) {
                            HStack {
                                if authService.isLoading {
                                    ProgressView()
                                        .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                } else {
                                    Text(isSignUp ? "Create Account" : "Sign In")
                                        .fontWeight(.semibold)
                                }
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(
                                LinearGradient(
                                    gradient: Gradient(colors: [
                                        Color(red: 0.2, green: 0.6, blue: 0.5),
                                        Color(red: 0.2, green: 0.5, blue: 0.6)
                                    ]),
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .foregroundColor(.white)
                            .cornerRadius(12)
                            .shadow(color: Color(red: 0.2, green: 0.5, blue: 0.5).opacity(0.4), radius: 8, x: 0, y: 4)
                        }
                        .disabled(authService.isLoading)

                        // Divider
                        HStack {
                            Rectangle()
                                .fill(Color(.systemGray4))
                                .frame(height: 1)
                            Text("or continue with")
                                .font(.caption)
                                .foregroundColor(.secondary)
                            Rectangle()
                                .fill(Color(.systemGray4))
                                .frame(height: 1)
                        }

                        // Social Login Buttons
                        VStack(spacing: 12) {
                            // Apple Sign In Button
                            SignInWithAppleButton(
                                onRequest: { request in
                                    request.requestedScopes = [.fullName, .email]
                                },
                                onCompletion: { result in
                                    authService.handleAppleSignIn(result: result)
                                    if authService.isAuthenticated {
                                        withAnimation {
                                            isLoggedIn = true
                                        }
                                    }
                                }
                            )
                            .signInWithAppleButtonStyle(.black)
                            .frame(height: 50)
                            .cornerRadius(12)

                            // Google Sign In Button
                            GoogleSignInButton {
                                handleGoogleSignIn()
                            }
                        }
                    }
                    .padding(24)
                    .background(Color(.systemBackground))
                    .cornerRadius(24)
                    .shadow(color: .black.opacity(0.2), radius: 15, x: 0, y: 8)
                    .padding(.horizontal, 20)

                    // Terms and Privacy
                    VStack(spacing: 8) {
                        Text("By continuing, you agree to our")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.6))

                        HStack(spacing: 4) {
                            Button("Terms of Service") {
                                // Show terms
                            }
                            .font(.caption)
                            .foregroundColor(Color(red: 0.3, green: 0.7, blue: 0.6))

                            Text("and")
                                .font(.caption)
                                .foregroundColor(.white.opacity(0.6))

                            Button("Privacy Policy") {
                                // Show privacy policy
                            }
                            .font(.caption)
                            .foregroundColor(Color(red: 0.3, green: 0.7, blue: 0.6))
                        }
                    }
                    .padding(.top, 20)
                    .padding(.bottom, 40)
                }
            }
        }
        .alert("Error", isPresented: $showError) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(errorMessage)
        }
        .alert("Password Reset", isPresented: $showResetSuccess) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("If an account exists with this email, you will receive a password reset link.")
        }
        .sheet(isPresented: $showForgotPassword) {
            ForgotPasswordSheet(
                email: $forgotPasswordEmail,
                isLoading: authService.isLoading,
                onSubmit: handleForgotPassword,
                onCancel: { showForgotPassword = false }
            )
            .presentationDetents([.height(300)])
        }
        .onChange(of: authService.isAuthenticated) { _, newValue in
            if newValue {
                withAnimation {
                    isLoggedIn = true
                }
                // Dismiss the login sheet
                dismiss()
            }
        }
        .onChange(of: authService.errorMessage) { _, newValue in
            if let error = newValue {
                showError(message: error)
            }
        }
    }

    private func handleEmailAuthentication() {
        focusedField = nil

        // Basic validation before calling service
        guard !email.isEmpty else {
            showError(message: "Please enter your email address")
            return
        }

        guard !password.isEmpty else {
            showError(message: "Please enter your password")
            return
        }

        if isSignUp {
            guard password == confirmPassword else {
                showError(message: "Passwords do not match")
                return
            }
        }

        // Call async authentication methods
        Task {
            do {
                if isSignUp {
                    try await authService.signUpWithEmail(
                        email: email,
                        password: password,
                        fullName: fullName
                    )
                } else {
                    try await authService.signInWithEmail(
                        email: email,
                        password: password
                    )
                }
                // Success - isAuthenticated will be set by the service
            } catch let error as AuthError {
                showError(message: error.errorDescription ?? "An error occurred")
            } catch {
                showError(message: error.localizedDescription)
            }
        }
    }

    private func handleGoogleSignIn() {
        Task {
            do {
                try await authService.signInWithGoogle()
            } catch let error as AuthError {
                showError(message: error.errorDescription ?? "Google Sign-In failed")
            } catch {
                showError(message: error.localizedDescription)
            }
        }
    }

    private func handleForgotPassword() {
        Task {
            do {
                try await authService.sendPasswordReset(email: forgotPasswordEmail)
                showForgotPassword = false
                showResetSuccess = true
            } catch let error as AuthError {
                showError(message: error.errorDescription ?? "An error occurred")
            } catch {
                showError(message: error.localizedDescription)
            }
        }
    }

    private func showError(message: String) {
        errorMessage = message
        showError = true
    }
}

// MARK: - Google Sign In Button

struct GoogleSignInButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                // Google "G" logo
                ZStack {
                    Circle()
                        .fill(Color.white)
                        .frame(width: 24, height: 24)

                    Text("G")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.red, .yellow, .green, .blue],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                }

                Text("Sign in with Google")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.primary)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(Color(.systemGray6))
            .cornerRadius(12)
        }
    }
}

// MARK: - Forgot Password Sheet

struct ForgotPasswordSheet: View {
    @Binding var email: String
    let isLoading: Bool
    let onSubmit: () -> Void
    let onCancel: () -> Void

    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                Text("Enter your email address and we'll send you a link to reset your password.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                VStack(alignment: .leading, spacing: 8) {
                    Text("Email")
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundColor(.secondary)

                    HStack {
                        Image(systemName: "envelope.fill")
                            .foregroundColor(Color(red: 0.2, green: 0.55, blue: 0.5))
                            .frame(width: 24)

                        TextField("Enter your email", text: $email)
                            .textContentType(.emailAddress)
                            .keyboardType(.emailAddress)
                            .autocapitalization(.none)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                }
                .padding(.horizontal)

                Button(action: onSubmit) {
                    HStack {
                        if isLoading {
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle(tint: .white))
                        } else {
                            Text("Send Reset Link")
                                .fontWeight(.semibold)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(Color(red: 0.2, green: 0.55, blue: 0.5))
                    .foregroundColor(.white)
                    .cornerRadius(12)
                }
                .disabled(isLoading || email.isEmpty)
                .padding(.horizontal)

                Spacer()
            }
            .padding(.top, 20)
            .navigationTitle("Reset Password")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel", action: onCancel)
                }
            }
        }
    }
}

#Preview {
    LoginView(isLoggedIn: .constant(false))
}
