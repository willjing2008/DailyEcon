import SwiftUI

struct MainTabView: View {
    @Binding var isLoggedIn: Bool
    @Binding var selectedTab: Int
    @Binding var deepLinkFactId: String?

    var body: some View {
        TabView(selection: $selectedTab) {
            // Home - Daily Facts
            NavigationStack {
                ContentView(deepLinkFactId: $deepLinkFactId)
                    .toolbar {
                        ToolbarItem(placement: .navigationBarTrailing) {
                            if isLoggedIn {
                                Menu {
                                    Button(action: {
                                        selectedTab = 3 // Go to Profile tab
                                    }) {
                                        Label("Profile", systemImage: "person.circle")
                                    }

                                    Button(action: {
                                        // Settings action
                                    }) {
                                        Label("Settings", systemImage: "gearshape")
                                    }

                                    Divider()

                                    Button(role: .destructive, action: {
                                        try? FirebaseAuthService.shared.signOut()
                                        withAnimation {
                                            isLoggedIn = false
                                        }
                                    }) {
                                        Label("Sign Out", systemImage: "rectangle.portrait.and.arrow.right")
                                    }
                                } label: {
                                    Image(systemName: "person.circle.fill")
                                        .font(.title2)
                                        .foregroundColor(.white)
                                }
                            } else {
                                Button(action: {
                                    selectedTab = 3 // Go to Profile tab to sign in
                                }) {
                                    Image(systemName: "person.circle")
                                        .font(.title2)
                                        .foregroundColor(.white)
                                }
                            }
                        }
                    }
            }
            .tabItem {
                Image(systemName: "lightbulb.fill")
                Text("Daily Fact")
            }
            .tag(0)

            // Browse
            NavigationStack {
                BrowseView()
            }
            .tabItem {
                Image(systemName: "square.grid.2x2.fill")
                Text("Browse")
            }
            .tag(1)

            // Favorites
            NavigationStack {
                FavoritesView()
            }
            .tabItem {
                Image(systemName: "heart.fill")
                Text("Favorites")
            }
            .tag(2)

            // Profile
            NavigationStack {
                ProfileView(isLoggedIn: $isLoggedIn)
            }
            .tabItem {
                Image(systemName: "person.fill")
                Text("Profile")
            }
            .tag(3)
        }
        .tint(Color(red: 0.2, green: 0.55, blue: 0.5))
    }
}

// MARK: - Browse View

struct BrowseView: View {
    var body: some View {
        ZStack {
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
                LazyVStack(spacing: 16) {
                    ForEach(FactCategory.allCases, id: \.self) { category in
                        NavigationLink(destination: CategoryFactsView(category: category)) {
                            CategoryCard(category: category)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding()
            }
            .navigationTitle("Browse")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

struct CategoryCard: View {
    let category: FactCategory

    private let categoryColors: [FactCategory: Color] = [
        .microeconomics: Color(red: 0.2, green: 0.6, blue: 0.4),
        .macroeconomics: Color(red: 0.2, green: 0.5, blue: 0.7),
        .finance: Color(red: 0.3, green: 0.7, blue: 0.5),
        .history: Color(red: 0.25, green: 0.55, blue: 0.65)
    ]

    private let categoryIcons: [FactCategory: String] = [
        .microeconomics: "chart.bar.fill",
        .macroeconomics: "globe.americas.fill",
        .finance: "dollarsign.circle.fill",
        .history: "clock.fill"
    ]

    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(categoryColors[category] ?? .blue)
                    .frame(width: 50, height: 50)

                Image(systemName: categoryIcons[category] ?? "questionmark")
                    .font(.title2)
                    .foregroundColor(.white)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(category.rawValue)
                    .font(.headline)
                    .foregroundColor(.primary)

                Text("\(factsCount(for: category)) facts")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
    }

    private func factsCount(for category: FactCategory) -> Int {
        FactsData.facts.filter { $0.category == category }.count
    }
}

// MARK: - Category Facts View

struct CategoryFactsView: View {
    let category: FactCategory

    private var facts: [EconomicsFact] {
        FactsData.facts.filter { $0.category == category }
    }

    private let categoryColors: [FactCategory: Color] = [
        .microeconomics: Color(red: 0.2, green: 0.6, blue: 0.4),
        .macroeconomics: Color(red: 0.2, green: 0.5, blue: 0.7),
        .finance: Color(red: 0.3, green: 0.7, blue: 0.5),
        .history: Color(red: 0.25, green: 0.55, blue: 0.65)
    ]

    var body: some View {
        ZStack {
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
                LazyVStack(spacing: 16) {
                    ForEach(Array(facts.enumerated()), id: \.element.id) { index, fact in
                        NavigationLink(destination: FactDetailView(fact: fact, category: category)) {
                            FactRowCard(fact: fact, index: index + 1, color: categoryColors[category] ?? .blue)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding()
            }
        }
        .navigationTitle(category.rawValue)
        .navigationBarTitleDisplayMode(.large)
    }
}

struct FactRowCard: View {
    let fact: EconomicsFact
    let index: Int
    let color: Color

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            // Fact number badge
            Text("\(index)")
                .font(.caption)
                .fontWeight(.bold)
                .foregroundColor(.white)
                .frame(width: 28, height: 28)
                .background(color)
                .cornerRadius(14)

            // Fact preview text
            Text(fact.fact)
                .font(.subheadline)
                .foregroundColor(.primary)
                .lineLimit(3)
                .multilineTextAlignment(.leading)

            Spacer()

            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.1), radius: 3, x: 0, y: 2)
    }
}

// MARK: - Fact Detail View

struct FactDetailView: View {
    let fact: EconomicsFact
    let category: FactCategory
    @State private var isFavorite: Bool = false

    private let categoryColors: [FactCategory: Color] = [
        .microeconomics: Color(red: 0.2, green: 0.6, blue: 0.4),
        .macroeconomics: Color(red: 0.2, green: 0.5, blue: 0.7),
        .finance: Color(red: 0.3, green: 0.7, blue: 0.5),
        .history: Color(red: 0.25, green: 0.55, blue: 0.65)
    ]

    var body: some View {
        ZStack {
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
                VStack(alignment: .leading, spacing: 24) {
                    // Category badge
                    Text(category.rawValue.uppercased())
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(categoryColors[category] ?? .blue)
                        .cornerRadius(8)

                    // Fact text
                    Text(fact.fact)
                        .font(.title3)
                        .fontWeight(.medium)
                        .foregroundColor(.primary)
                        .lineSpacing(6)

                    // Learn more link
                    if let urlString = fact.learnMoreURL, let url = URL(string: urlString) {
                        Link(destination: url) {
                            HStack {
                                Text("Learn More")
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                Image(systemName: "arrow.up.right")
                                    .font(.caption)
                            }
                            .foregroundColor(categoryColors[category] ?? .blue)
                        }
                    }

                    Spacer()
                }
                .padding(24)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.systemBackground))
                .cornerRadius(20)
                .shadow(color: .black.opacity(0.2), radius: 10, x: 0, y: 5)
                .padding()
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: toggleFavorite) {
                    Image(systemName: isFavorite ? "heart.fill" : "heart")
                        .foregroundColor(isFavorite ? .red : .white)
                }
            }
        }
        .onAppear {
            isFavorite = SharedDataManager.shared.isFavorite(factId: fact.id)
            // Record that user viewed a fact
            SharedDataManager.shared.recordFactRead()
        }
    }

    private func toggleFavorite() {
        let factId = fact.id
        if isFavorite {
            Task {
                await SyncManager.shared.removeFavorite(factId: factId)
                isFavorite = false
            }
        } else {
            Task {
                await SyncManager.shared.addFavorite(factId: factId)
                isFavorite = true
            }
        }
    }
}

// MARK: - Favorites View

struct FavoritesView: View {
    @State private var favoriteIds: [String] = []
    @State private var refreshTrigger = false

    private let categoryColors: [FactCategory: Color] = [
        .microeconomics: Color(red: 0.2, green: 0.6, blue: 0.4),
        .macroeconomics: Color(red: 0.2, green: 0.5, blue: 0.7),
        .finance: Color(red: 0.3, green: 0.7, blue: 0.5),
        .history: Color(red: 0.25, green: 0.55, blue: 0.65)
    ]

    private let sharedCategoryColors: [SharedFactCategory: Color] = [
        .microeconomics: Color(red: 0.2, green: 0.6, blue: 0.4),
        .macroeconomics: Color(red: 0.2, green: 0.5, blue: 0.7),
        .finance: Color(red: 0.3, green: 0.7, blue: 0.5),
        .history: Color(red: 0.25, green: 0.55, blue: 0.65)
    ]

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.1, green: 0.2, blue: 0.3),
                    Color(red: 0.15, green: 0.3, blue: 0.35)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            if favoriteIds.isEmpty {
                // Empty state
                VStack(spacing: 20) {
                    Spacer()

                    Image(systemName: "heart.slash")
                        .font(.system(size: 60))
                        .foregroundColor(.white.opacity(0.5))

                    Text("No Favorites Yet")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)

                    Text("Tap the heart icon on any fact to save it here")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.7))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 40)

                    Spacer()
                }
            } else {
                // Favorites list
                ScrollView {
                    LazyVStack(spacing: 16) {
                        ForEach(favoriteIds, id: \.self) { factId in
                            FavoriteFactCard(
                                factId: factId,
                                categoryColors: categoryColors,
                                sharedCategoryColors: sharedCategoryColors,
                                onRemove: {
                                    removeFavorite(factId: factId)
                                }
                            )
                        }
                    }
                    .padding()
                }
            }
        }
        .navigationTitle("Favorites")
        .navigationBarTitleDisplayMode(.large)
        .onAppear {
            loadFavorites()
        }
    }

    private func loadFavorites() {
        favoriteIds = SharedDataManager.shared.favoriteFactIds
    }

    private func removeFavorite(factId: String) {
        Task {
            await SyncManager.shared.removeFavorite(factId: factId)
            favoriteIds = SharedDataManager.shared.favoriteFactIds
        }
    }
}

struct FavoriteFactCard: View {
    let factId: String
    let categoryColors: [FactCategory: Color]
    let sharedCategoryColors: [SharedFactCategory: Color]
    let onRemove: () -> Void

    private var factData: (category: String, fact: String, color: Color)? {
        // Check SharedFactsData first
        if let sharedFact = SharedFactsData.facts.first(where: { $0.id == factId }) {
            let color = sharedCategoryColors[sharedFact.category] ?? .blue
            return (sharedFact.category.rawValue, sharedFact.fact, color)
        }
        // Check FactsData (now stable IDs like "micro_1")
        if let fact = FactsData.facts.first(where: { $0.id == factId }) {
            let color = categoryColors[fact.category] ?? .blue
            return (fact.category.rawValue, fact.fact, color)
        }
        return nil
    }

    var body: some View {
        if let data = factData {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text(data.category.uppercased())
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(data.color)
                        .cornerRadius(6)

                    Spacer()

                    Button(action: onRemove) {
                        Image(systemName: "heart.fill")
                            .font(.title3)
                            .foregroundColor(.red)
                    }
                }

                Text(data.fact)
                    .font(.subheadline)
                    .foregroundColor(.primary)
                    .lineSpacing(2)
            }
            .padding()
            .background(Color(.systemBackground))
            .cornerRadius(16)
            .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
        }
    }
}

// MARK: - Profile View

struct ProfileView: View {
    @Binding var isLoggedIn: Bool
    @ObservedObject private var authService = FirebaseAuthService.shared
    @State private var showSettings = false
    @State private var showLogin = false

    // Stats that refresh when view appears
    @State private var currentStreak: Int = 0
    @State private var totalFactsRead: Int = 0
    @State private var favoritesCount: Int = 0

    private var userName: String {
        authService.currentUser?.fullName ?? "Economics Enthusiast"
    }

    private var userEmail: String {
        authService.currentUser?.email ?? "user@example.com"
    }

    private var providerIcon: String {
        switch authService.currentUser?.provider {
        case "apple": return "apple.logo"
        case "google": return "g.circle.fill"
        case "email": return "envelope.fill"
        default: return "person.fill"
        }
    }

    private var providerName: String {
        switch authService.currentUser?.provider {
        case "apple": return "Apple"
        case "google": return "Google"
        case "email": return "Email"
        default: return "Unknown"
        }
    }

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.1, green: 0.2, blue: 0.3),
                    Color(red: 0.15, green: 0.3, blue: 0.35)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            if isLoggedIn {
                // Authenticated user view
                authenticatedProfileView
            } else {
                // Guest user view with sign-in prompt
                guestProfileView
            }
        }
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.large)
        .sheet(isPresented: $showSettings) {
            SettingsView(isLoggedIn: $isLoggedIn)
        }
        .sheet(isPresented: $showLogin) {
            LoginView(isLoggedIn: $isLoggedIn)
        }
        .onChange(of: authService.isAuthenticated) { _, newValue in
            if newValue {
                // User successfully logged in - update state and dismiss sheet
                withAnimation {
                    isLoggedIn = true
                }
                showLogin = false
                // Refresh stats after login
                refreshStats()
            }
        }
        .onAppear {
            refreshStats()
        }
    }

    // MARK: - Authenticated Profile View

    private var authenticatedProfileView: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Profile Header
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

                        Text(String(userName.prefix(1)).uppercased())
                            .font(.system(size: 40, weight: .bold))
                            .foregroundColor(.white)
                    }
                    .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 5)

                    VStack(spacing: 4) {
                        Text(userName)
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.white)

                        Text(userEmail)
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.7))

                        HStack(spacing: 4) {
                            Image(systemName: providerIcon)
                                .font(.caption)
                            Text("Signed in with \(providerName)")
                                .font(.caption)
                        }
                        .foregroundColor(.white.opacity(0.5))
                        .padding(.top, 4)
                    }
                }
                .padding(.top, 20)

                // Stats Card - Using real data
                statsCard

                // Settings List
                settingsMenuList

                // Sign Out Button
                Button(action: {
                    try? authService.signOut()
                    withAnimation {
                        isLoggedIn = false
                    }
                }) {
                    HStack {
                        Image(systemName: "rectangle.portrait.and.arrow.right")
                        Text("Sign Out")
                    }
                    .font(.headline)
                    .foregroundColor(.red)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(Color(.systemBackground))
                    .cornerRadius(16)
                    .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
                }
                .padding(.horizontal)
                .padding(.bottom, 40)
            }
        }
    }

    // MARK: - Guest Profile View

    private var guestProfileView: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Guest Header
                VStack(spacing: 16) {
                    ZStack {
                        Circle()
                            .fill(Color(.systemGray4))
                            .frame(width: 100, height: 100)

                        Image(systemName: "person.fill")
                            .font(.system(size: 44))
                            .foregroundColor(.white)
                    }
                    .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 5)

                    VStack(spacing: 4) {
                        Text("Guest User")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.white)

                        Text("Sign in to sync your progress")
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.7))
                    }
                }
                .padding(.top, 20)

                // Stats Card
                statsCard

                // Sign In Benefits Card
                VStack(alignment: .leading, spacing: 16) {
                    Text("Why create an account?")
                        .font(.headline)
                        .foregroundColor(.primary)

                    benefitRow(icon: "icloud.fill", title: "Sync Across Devices", description: "Access your progress on all your devices")
                    benefitRow(icon: "arrow.clockwise.icloud.fill", title: "Backup Your Data", description: "Never lose your streaks and favorites")
                    benefitRow(icon: "checkmark.shield.fill", title: "Secure & Private", description: "Your data is encrypted and protected")
                }
                .padding(20)
                .background(Color(.systemBackground))
                .cornerRadius(16)
                .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
                .padding(.horizontal)

                // Sign In Button
                Button(action: { showLogin = true }) {
                    HStack {
                        Image(systemName: "person.badge.plus")
                        Text("Sign In or Create Account")
                    }
                    .font(.headline)
                    .foregroundColor(.white)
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
                    .cornerRadius(16)
                    .shadow(color: Color(red: 0.2, green: 0.5, blue: 0.5).opacity(0.4), radius: 8, x: 0, y: 4)
                }
                .padding(.horizontal)

                // Settings List (without account-specific options)
                guestSettingsMenuList

                Spacer()
                    .frame(height: 40)
            }
        }
    }

    // MARK: - Shared Components

    private var statsCard: some View {
        HStack(spacing: 0) {
            StatItem(value: "\(currentStreak)", label: "Day Streak")
            Divider()
                .frame(height: 40)
            StatItem(value: "\(totalFactsRead)", label: "Facts Read")
            Divider()
                .frame(height: 40)
            StatItem(value: "\(favoritesCount)", label: "Favorites")
        }
        .padding(.vertical, 20)
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
        .padding(.horizontal)
        .onAppear {
            refreshStats()
        }
    }

    private func refreshStats() {
        currentStreak = SharedDataManager.shared.currentStreak
        totalFactsRead = SharedDataManager.shared.totalFactsRead
        favoritesCount = countValidFavorites()
    }

    /// Count only favorites that match existing facts (same logic as FavoritesView)
    private func countValidFavorites() -> Int {
        let favoriteIds = SharedDataManager.shared.favoriteFactIds
        var validCount = 0

        for factId in favoriteIds {
            // Check SharedFactsData (stable IDs like "history_1")
            if SharedFactsData.facts.contains(where: { $0.id == factId }) {
                validCount += 1
                continue
            }
            // Check FactsData (now also stable IDs like "micro_1")
            if FactsData.facts.contains(where: { $0.id == factId }) {
                validCount += 1
            }
        }

        return validCount
    }

    private var settingsMenuList: some View {
        VStack(spacing: 0) {
            Button(action: { showSettings = true }) {
                ProfileMenuItem(icon: "gearshape.fill", title: "Settings", color: .gray)
            }
            Divider().padding(.leading, 56)

            Link(destination: URL(string: "https://willjing2008.github.io/dailyecon-website/terms")!) {
                ProfileMenuItem(icon: "doc.text", title: "Terms of Service", color: Color(red: 0.2, green: 0.55, blue: 0.5))
            }
            Divider().padding(.leading, 56)

            Link(destination: URL(string: "https://willjing2008.github.io/dailyecon-website/privacy")!) {
                ProfileMenuItem(icon: "hand.raised", title: "Privacy Policy", color: .blue)
            }
            Divider().padding(.leading, 56)

            Link(destination: URL(string: "mailto:support@dailyecon.app")!) {
                ProfileMenuItem(icon: "questionmark.circle.fill", title: "Help & Support", color: .orange)
            }
        }
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
        .padding(.horizontal)
    }

    private var guestSettingsMenuList: some View {
        VStack(spacing: 0) {
            Link(destination: URL(string: "https://willjing2008.github.io/dailyecon-website/terms")!) {
                ProfileMenuItem(icon: "doc.text", title: "Terms of Service", color: Color(red: 0.2, green: 0.55, blue: 0.5))
            }
            Divider().padding(.leading, 56)

            Link(destination: URL(string: "https://willjing2008.github.io/dailyecon-website/privacy")!) {
                ProfileMenuItem(icon: "hand.raised", title: "Privacy Policy", color: .blue)
            }
            Divider().padding(.leading, 56)

            Link(destination: URL(string: "mailto:support@dailyecon.app")!) {
                ProfileMenuItem(icon: "questionmark.circle.fill", title: "Help & Support", color: .orange)
            }
        }
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
        .padding(.horizontal)
    }

    private func benefitRow(icon: String, title: String, description: String) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(Color(red: 0.2, green: 0.55, blue: 0.5))
                .frame(width: 32)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.medium)
                Text(description)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
    }
}

struct StatItem: View {
    let value: String
    let label: String

    var body: some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(Color(red: 0.2, green: 0.55, blue: 0.5))

            Text(label)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
    }
}

struct ProfileMenuItem: View {
    let icon: String
    let title: String
    let color: Color

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(color)
                .frame(width: 24)

            Text(title)
                .font(.body)
                .foregroundColor(.primary)

            Spacer()

            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
    }
}

#Preview {
    MainTabView(isLoggedIn: .constant(true), selectedTab: .constant(0), deepLinkFactId: .constant(nil))
}
