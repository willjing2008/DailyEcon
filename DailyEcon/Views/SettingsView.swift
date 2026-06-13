import SwiftUI

struct SettingsView: View {
    @Binding var isLoggedIn: Bool
    @ObservedObject private var authService = FirebaseAuthService.shared

    @State private var showDeleteConfirmation = false
    @State private var showReauthentication = false
    @State private var showSignOutConfirmation = false
    @State private var showError = false
    @State private var errorMessage = ""
    @State private var reauthEmail = ""
    @State private var reauthPassword = ""
    @State private var isDeleting = false

    var body: some View {
        NavigationView {
            List {
                // MARK: - Account Section (only when logged in)
                if isLoggedIn, let user = authService.currentUser {
                    Section {
                        HStack {
                            ZStack {
                                Circle()
                                    .fill(Color(red: 0.2, green: 0.55, blue: 0.5))
                                    .frame(width: 50, height: 50)

                                Text(String(user.fullName?.prefix(1) ?? "U"))
                                    .font(.title2)
                                    .fontWeight(.bold)
                                    .foregroundColor(.white)
                            }

                            VStack(alignment: .leading, spacing: 4) {
                                Text(user.fullName ?? "User")
                                    .font(.headline)
                                if let email = user.email {
                                    Text(email)
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                                Text("Signed in with \(user.provider.capitalized)")
                                    .font(.caption2)
                                    .foregroundColor(.secondary)
                            }
                        }
                        .padding(.vertical, 8)
                    } header: {
                        Text("Account")
                    }
                }

                // MARK: - Statistics Section
                Section {
                    StatRow(title: "Current Streak", value: "\(SharedDataManager.shared.currentStreak) days", icon: "flame.fill", color: .orange)
                    StatRow(title: "Facts Read Today", value: "\(SharedDataManager.shared.factsReadToday)", icon: "book.fill", color: .blue)
                    StatRow(title: "Total Facts Read", value: "\(SharedDataManager.shared.totalFactsRead)", icon: "star.fill", color: .yellow)
                    StatRow(title: "Favorites", value: "\(SharedDataManager.shared.favoriteFactIds.count)", icon: "heart.fill", color: .red)
                } header: {
                    Text("Statistics")
                }

                // MARK: - Legal Section
                Section {
                    Link(destination: URL(string: "https://willjing2008.github.io/dailyecon-website/terms")!) {
                        HStack {
                            Image(systemName: "doc.text")
                                .foregroundColor(Color(red: 0.2, green: 0.55, blue: 0.5))
                            Text("Terms of Service")
                            Spacer()
                            Image(systemName: "arrow.up.right")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    .foregroundColor(.primary)

                    Link(destination: URL(string: "https://willjing2008.github.io/dailyecon-website/privacy")!) {
                        HStack {
                            Image(systemName: "hand.raised")
                                .foregroundColor(Color(red: 0.2, green: 0.55, blue: 0.5))
                            Text("Privacy Policy")
                            Spacer()
                            Image(systemName: "arrow.up.right")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    .foregroundColor(.primary)
                } header: {
                    Text("Legal")
                }

                // MARK: - App Info Section
                Section {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text(Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0")
                            .foregroundColor(.secondary)
                    }

                    HStack {
                        Text("Build")
                        Spacer()
                        Text(Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1")
                            .foregroundColor(.secondary)
                    }
                } header: {
                    Text("App Info")
                }

                // MARK: - Sign Out Section (only when logged in)
                if isLoggedIn {
                    Section {
                        Button(action: { showSignOutConfirmation = true }) {
                            HStack {
                                Image(systemName: "rectangle.portrait.and.arrow.right")
                                Text("Sign Out")
                            }
                            .foregroundColor(.orange)
                        }
                    }

                    // MARK: - Danger Zone Section
                    Section {
                        Button(action: { showDeleteConfirmation = true }) {
                            HStack {
                                if isDeleting {
                                    ProgressView()
                                        .progressViewStyle(CircularProgressViewStyle())
                                } else {
                                    Image(systemName: "trash")
                                }
                                Text("Delete Account")
                            }
                            .foregroundColor(.red)
                        }
                        .disabled(isDeleting)
                    } header: {
                        Text("Danger Zone")
                    } footer: {
                        Text("Deleting your account will permanently remove all your data including your reading history, streaks, and favorites. This action cannot be undone.")
                            .font(.caption)
                    }
                }
            }
            .navigationTitle("Settings")
            .alert("Sign Out", isPresented: $showSignOutConfirmation) {
                Button("Cancel", role: .cancel) { }
                Button("Sign Out", role: .destructive) {
                    signOut()
                }
            } message: {
                Text("Are you sure you want to sign out?")
            }
            .alert("Delete Account", isPresented: $showDeleteConfirmation) {
                Button("Cancel", role: .cancel) { }
                Button("Delete", role: .destructive) {
                    // Check if we need re-authentication
                    if authService.currentUser?.provider == "email" {
                        showReauthentication = true
                    } else {
                        deleteAccount()
                    }
                }
            } message: {
                Text("Are you sure you want to delete your account? This action cannot be undone and all your data will be permanently lost.")
            }
            .sheet(isPresented: $showReauthentication) {
                ReauthenticationSheet(
                    email: $reauthEmail,
                    password: $reauthPassword,
                    isLoading: isDeleting,
                    onSubmit: {
                        Task {
                            await reauthenticateAndDelete()
                        }
                    },
                    onCancel: { showReauthentication = false }
                )
                .presentationDetents([.height(350)])
            }
            .alert("Error", isPresented: $showError) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(errorMessage)
            }
        }
    }

    private func signOut() {
        do {
            try authService.signOut()
            isLoggedIn = false
        } catch {
            errorMessage = error.localizedDescription
            showError = true
        }
    }

    private func deleteAccount() {
        isDeleting = true
        Task {
            do {
                try await authService.deleteAccount()
                isLoggedIn = false
            } catch let error as AuthError {
                if error == .requiresRecentLogin {
                    showReauthentication = true
                } else {
                    errorMessage = error.localizedDescription ?? "Failed to delete account"
                    showError = true
                }
            } catch {
                errorMessage = error.localizedDescription
                showError = true
            }
            isDeleting = false
        }
    }

    private func reauthenticateAndDelete() async {
        isDeleting = true
        do {
            try await authService.reauthenticate(email: reauthEmail, password: reauthPassword)
            showReauthentication = false
            try await authService.deleteAccount()
            isLoggedIn = false
        } catch let error as AuthError {
            errorMessage = error.localizedDescription ?? "Failed to delete account"
            showError = true
        } catch {
            errorMessage = error.localizedDescription
            showError = true
        }
        isDeleting = false
    }
}

// MARK: - Stat Row

struct StatRow: View {
    let title: String
    let value: String
    let icon: String
    let color: Color

    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(color)
                .frame(width: 24)
            Text(title)
            Spacer()
            Text(value)
                .foregroundColor(.secondary)
                .fontWeight(.medium)
        }
    }
}

// MARK: - Re-authentication Sheet

struct ReauthenticationSheet: View {
    @Binding var email: String
    @Binding var password: String
    let isLoading: Bool
    let onSubmit: () -> Void
    let onCancel: () -> Void

    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                Text("For security, please enter your password to confirm account deletion.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                VStack(spacing: 16) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Email")
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .foregroundColor(.secondary)

                        TextField("Email", text: $email)
                            .textContentType(.emailAddress)
                            .keyboardType(.emailAddress)
                            .autocapitalization(.none)
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(12)
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Password")
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .foregroundColor(.secondary)

                        SecureField("Password", text: $password)
                            .textContentType(.password)
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(12)
                    }
                }
                .padding(.horizontal)

                Button(action: onSubmit) {
                    HStack {
                        if isLoading {
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle(tint: .white))
                        } else {
                            Text("Delete My Account")
                                .fontWeight(.semibold)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(Color.red)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                }
                .disabled(isLoading || email.isEmpty || password.isEmpty)
                .padding(.horizontal)

                Spacer()
            }
            .padding(.top, 20)
            .navigationTitle("Confirm Deletion")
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
    SettingsView(isLoggedIn: .constant(true))
}
