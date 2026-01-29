import SwiftUI
import WidgetKit

struct ContentView: View {
    @Binding var deepLinkFactId: String?
    @State private var currentFact: EconomicsFact?
    @State private var currentSharedFact: SharedFact?
    @State private var isAnimating = false
    @State private var showingDailyFact = true
    @State private var isFavorite = false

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

    init(deepLinkFactId: Binding<String?> = .constant(nil)) {
        self._deepLinkFactId = deepLinkFactId
        // Initialize with the daily fact from SharedDataManager (same as widget)
        let sharedFact = SharedDataManager.shared.getDailyFact()
        self._currentSharedFact = State(initialValue: sharedFact)
    }

    /// The category to display (works with both fact types)
    private var displayCategory: String {
        if let fact = currentFact {
            return fact.category.rawValue
        } else if let sharedFact = currentSharedFact {
            return sharedFact.category.rawValue
        }
        return "Economics"
    }

    /// The category color to use
    private var displayCategoryColor: Color {
        if let fact = currentFact {
            return categoryColors[fact.category] ?? .blue
        } else if let sharedFact = currentSharedFact {
            return sharedCategoryColors[sharedFact.category] ?? .blue
        }
        return .blue
    }

    /// The fact text to display
    private var displayFactText: String {
        if let fact = currentFact {
            return fact.fact
        } else if let sharedFact = currentSharedFact {
            return sharedFact.fact
        }
        return "Loading..."
    }

    /// The learn more URL if available
    private var displayLearnMoreURL: URL? {
        if let fact = currentFact, let urlString = fact.learnMoreURL {
            return URL(string: urlString)
        } else if let sharedFact = currentSharedFact, let urlString = sharedFact.learnMoreURL {
            return URL(string: urlString)
        }
        return nil
    }

    /// The current fact ID for favorites
    private var currentFactId: String? {
        if let fact = currentFact {
            return fact.id.uuidString
        } else if let sharedFact = currentSharedFact {
            return sharedFact.id
        }
        return nil
    }

    /// Toggle favorite status
    private func toggleFavorite() {
        guard let factId = currentFactId else { return }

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

    /// Check if current fact is favorited
    private func checkFavoriteStatus() {
        guard let factId = currentFactId else {
            isFavorite = false
            return
        }
        isFavorite = SharedDataManager.shared.isFavorite(factId: factId)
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

            VStack(spacing: 30) {
                Text("Daily Econ")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)

                Spacer()

                // Fact Card
                VStack(alignment: .leading, spacing: 16) {
                    // Category Label + Favorite Button
                    HStack {
                        Text(displayCategory.uppercased())
                            .font(.caption)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(displayCategoryColor)
                            .cornerRadius(8)

                        Spacer()

                        Button(action: toggleFavorite) {
                            Image(systemName: isFavorite ? "heart.fill" : "heart")
                                .font(.title2)
                                .foregroundColor(isFavorite ? .red : .gray)
                        }
                    }

                    // Fact Text
                    Text(displayFactText)
                        .font(.title3)
                        .fontWeight(.medium)
                        .foregroundColor(.primary)
                        .lineSpacing(4)

                    // Learn More Link
                    if let url = displayLearnMoreURL {
                        Link(destination: url) {
                            HStack {
                                Text("Learn More")
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                Image(systemName: "arrow.up.right")
                                    .font(.caption)
                            }
                            .foregroundColor(displayCategoryColor)
                        }
                    }
                }
                .padding(24)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.systemBackground))
                .cornerRadius(20)
                .shadow(color: .black.opacity(0.2), radius: 10, x: 0, y: 5)
                .padding(.horizontal, 20)
                .scaleEffect(isAnimating ? 0.95 : 1.0)
                .opacity(isAnimating ? 0.5 : 1.0)

                Spacer()

                // Next Fact Button
                Button(action: {
                    withAnimation(.easeInOut(duration: 0.15)) {
                        isAnimating = true
                    }

                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
                        // Switch to random facts from the full dataset
                        currentSharedFact = nil
                        currentFact = FactsData.randomFact()
                        showingDailyFact = false
                        withAnimation(.easeInOut(duration: 0.15)) {
                            isAnimating = false
                        }
                    }
                }) {
                    HStack {
                        Image(systemName: "arrow.clockwise")
                        Text("Next Fact")
                    }
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding(.horizontal, 40)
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
                    .cornerRadius(30)
                    .shadow(color: .black.opacity(0.3), radius: 5, x: 0, y: 3)
                }
                .padding(.bottom, 40)
            }
            .padding(.top, 60)
        }
        .onAppear {
            // Record that user read a fact and refresh widget
            SharedDataManager.shared.recordFactRead()
            WidgetCenter.shared.reloadAllTimelines()
            checkFavoriteStatus()
        }
        .onChange(of: currentFact?.id) { _, _ in
            checkFavoriteStatus()
        }
        .onChange(of: currentSharedFact?.id) { _, _ in
            checkFavoriteStatus()
        }
        .onChange(of: deepLinkFactId) { _, newValue in
            if let factId = newValue {
                // First check SharedFactsData (widget facts)
                if let sharedFact = SharedFactsData.facts.first(where: { $0.id == factId }) {
                    withAnimation {
                        currentFact = nil
                        currentSharedFact = sharedFact
                        showingDailyFact = true
                    }
                }
                // Then check the full FactsData (convert UUID to String for comparison)
                else if let fact = FactsData.facts.first(where: { $0.id.uuidString == factId }) {
                    withAnimation {
                        currentSharedFact = nil
                        currentFact = fact
                        showingDailyFact = false
                    }
                }
                // Clear the deep link after handling
                deepLinkFactId = nil
            }
        }
    }
}

#Preview {
    ContentView(deepLinkFactId: .constant(nil))
}
