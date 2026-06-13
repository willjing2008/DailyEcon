import Foundation

/// Manages shared data between the main app and widgets using App Groups
class SharedDataManager {
    static let shared = SharedDataManager()

    private let appGroupIdentifier = "group.com.dailyecon.shared"
    private let currentStreakKey = "currentStreak"
    private let lastReadDateKey = "lastReadDate"
    private let factsReadTodayKey = "factsReadToday"
    private let totalFactsReadKey = "totalFactsRead"
    private let favoritesKey = "favorites"
    private let dailyFactKey = "dailyFact"
    private let dailyFactDateKey = "dailyFactDate"

    private var sharedDefaults: UserDefaults? {
        UserDefaults(suiteName: appGroupIdentifier)
    }

    private init() {
        // Ensure daily fact is set on initialization
        _ = getDailyFact()
    }

    // MARK: - Streak Management

    var currentStreak: Int {
        get { sharedDefaults?.integer(forKey: currentStreakKey) ?? 0 }
        set { sharedDefaults?.set(newValue, forKey: currentStreakKey) }
    }

    var lastReadDate: Date? {
        get { sharedDefaults?.object(forKey: lastReadDateKey) as? Date }
        set { sharedDefaults?.set(newValue, forKey: lastReadDateKey) }
    }

    var factsReadToday: Int {
        get { sharedDefaults?.integer(forKey: factsReadTodayKey) ?? 0 }
        set { sharedDefaults?.set(newValue, forKey: factsReadTodayKey) }
    }

    var totalFactsRead: Int {
        get { sharedDefaults?.integer(forKey: totalFactsReadKey) ?? 0 }
        set { sharedDefaults?.set(newValue, forKey: totalFactsReadKey) }
    }

    // MARK: - Favorites

    var favoriteFactIds: [String] {
        get { sharedDefaults?.stringArray(forKey: favoritesKey) ?? [] }
        set { sharedDefaults?.set(newValue, forKey: favoritesKey) }
    }

    func addFavorite(factId: String) {
        var favorites = favoriteFactIds
        if !favorites.contains(factId) {
            favorites.append(factId)
            favoriteFactIds = favorites
        }
    }

    func removeFavorite(factId: String) {
        var favorites = favoriteFactIds
        favorites.removeAll { $0 == factId }
        favoriteFactIds = favorites
    }

    func isFavorite(factId: String) -> Bool {
        favoriteFactIds.contains(factId)
    }

    // MARK: - Streak Logic

    func recordFactRead() {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())

        totalFactsRead += 1

        if let lastDate = lastReadDate {
            let lastDay = calendar.startOfDay(for: lastDate)

            if lastDay == today {
                // Same day, just increment today's count
                factsReadToday += 1
            } else if calendar.isDate(lastDay, inSameDayAs: calendar.date(byAdding: .day, value: -1, to: today)!) {
                // Yesterday - continue streak
                currentStreak += 1
                factsReadToday = 1
                lastReadDate = Date()
            } else {
                // Streak broken - reset
                currentStreak = 1
                factsReadToday = 1
                lastReadDate = Date()
            }
        } else {
            // First time reading
            currentStreak = 1
            factsReadToday = 1
            lastReadDate = Date()
        }
    }

    // MARK: - Daily Fact

    /// Gets today's daily fact, ensuring consistency between app and widget
    func getDailyFact() -> SharedFact {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())

        // Check if we have a stored fact for today with a valid stable ID
        if let storedDate = sharedDefaults?.object(forKey: dailyFactDateKey) as? Date,
           calendar.isDate(storedDate, inSameDayAs: today),
           let factData = sharedDefaults?.data(forKey: dailyFactKey),
           let storedFact = try? JSONDecoder().decode(SharedFact.self, from: factData),
           SharedFactsData.facts.contains(where: { $0.id == storedFact.id }) {
            // Valid cached fact with matching ID in our facts list
            return storedFact
        }

        // Calculate new daily fact based on day of year
        let dayOfYear = calendar.ordinality(of: .day, in: .year, for: Date()) ?? 1
        let facts = SharedFactsData.facts
        let index = (dayOfYear - 1) % facts.count
        let dailyFact = facts[index]

        // Store it for consistency
        if let factData = try? JSONEncoder().encode(dailyFact) {
            sharedDefaults?.set(factData, forKey: dailyFactKey)
            sharedDefaults?.set(today, forKey: dailyFactDateKey)
        }

        return dailyFact
    }

    /// Gets the stored daily fact ID (for deep linking from widget to app)
    var dailyFactId: String? {
        if let factData = sharedDefaults?.data(forKey: dailyFactKey),
           let storedFact = try? JSONDecoder().decode(SharedFact.self, from: factData) {
            return storedFact.id
        }
        return nil
    }

    func getRandomFact() -> SharedFact {
        SharedFactsData.facts.randomElement() ?? SharedFactsData.facts[0]
    }

    // MARK: - Reset All User Data

    /// Clears all user-specific data from local storage
    /// Called on sign out to ensure next user starts fresh
    func resetAllData() {
        currentStreak = 0
        lastReadDate = nil
        factsReadToday = 0
        totalFactsRead = 0
        favoriteFactIds = []
    }
}

// MARK: - Shared Models (accessible by both app and widget)

enum SharedFactCategory: String, CaseIterable, Codable {
    case microeconomics = "Microeconomics"
    case macroeconomics = "Macroeconomics"
    case finance = "Finance"
    case history = "History"
}

struct SharedFact: Identifiable, Codable {
    let id: String
    let category: SharedFactCategory
    let fact: String
    let learnMoreURL: String?

    init(id: String = UUID().uuidString, category: SharedFactCategory, fact: String, learnMoreURL: String? = nil) {
        self.id = id
        self.category = category
        self.fact = fact
        self.learnMoreURL = learnMoreURL
    }
}

// MARK: - Shared Facts Data (optimized for widget readability)

struct SharedFactsData {
    static let facts: [SharedFact] = [
        // Microeconomics - Short, punchy facts (IDs: micro_1 to micro_8)
        SharedFact(id: "micro_1", category: .microeconomics, fact: "Higher prices = lower demand. That's the law of demand in action.", learnMoreURL: "https://en.wikipedia.org/wiki/Law_of_demand"),
        SharedFact(id: "micro_2", category: .microeconomics, fact: "Every choice has a cost: what you give up is your opportunity cost.", learnMoreURL: "https://en.wikipedia.org/wiki/Opportunity_cost"),
        SharedFact(id: "micro_3", category: .microeconomics, fact: "Insulin demand barely changes with price. That's inelastic demand.", learnMoreURL: "https://en.wikipedia.org/wiki/Price_elasticity_of_demand"),
        SharedFact(id: "micro_4", category: .microeconomics, fact: "One seller, no competition = monopoly. Usually means higher prices.", learnMoreURL: "https://en.wikipedia.org/wiki/Monopoly"),
        SharedFact(id: "micro_5", category: .microeconomics, fact: "Your 10th pizza slice is less satisfying than your 1st. That's diminishing marginal utility.", learnMoreURL: "https://en.wikipedia.org/wiki/Marginal_utility"),
        SharedFact(id: "micro_6", category: .microeconomics, fact: "Game theory: your best move depends on what others do.", learnMoreURL: "https://en.wikipedia.org/wiki/Game_theory"),
        SharedFact(id: "micro_7", category: .microeconomics, fact: "Losing $100 hurts twice as much as gaining $100 feels good.", learnMoreURL: "https://en.wikipedia.org/wiki/Loss_aversion"),
        SharedFact(id: "micro_8", category: .microeconomics, fact: "Pollution is an externality: a cost paid by people not in the transaction.", learnMoreURL: "https://en.wikipedia.org/wiki/Externality"),

        // Macroeconomics - Short, punchy facts (IDs: macro_1 to macro_8)
        SharedFact(id: "macro_1", category: .macroeconomics, fact: "GDP = everything a country produces in a year. It's the economy's report card.", learnMoreURL: "https://en.wikipedia.org/wiki/Gross_domestic_product"),
        SharedFact(id: "macro_2", category: .macroeconomics, fact: "Inflation makes your money worth less over time. Prices go up, buying power goes down.", learnMoreURL: "https://en.wikipedia.org/wiki/Inflation"),
        SharedFact(id: "macro_3", category: .macroeconomics, fact: "Unemployment rate: % of people who want jobs but can't find them.", learnMoreURL: "https://en.wikipedia.org/wiki/Unemployment"),
        SharedFact(id: "macro_4", category: .macroeconomics, fact: "Central banks raise interest rates to cool inflation. Higher rates = less spending.", learnMoreURL: "https://en.wikipedia.org/wiki/Monetary_policy"),
        SharedFact(id: "macro_5", category: .macroeconomics, fact: "Two quarters of shrinking GDP = recession. The economy is contracting.", learnMoreURL: "https://en.wikipedia.org/wiki/Recession"),
        SharedFact(id: "macro_6", category: .macroeconomics, fact: "Stagflation: high inflation + high unemployment + no growth. A rare triple threat.", learnMoreURL: "https://en.wikipedia.org/wiki/Stagflation"),
        SharedFact(id: "macro_7", category: .macroeconomics, fact: "Trade benefits everyone. Even if you're better at everything, specialization wins.", learnMoreURL: "https://en.wikipedia.org/wiki/Comparative_advantage"),
        SharedFact(id: "macro_8", category: .macroeconomics, fact: "Spend $1, create $2+ of economic activity. That's the multiplier effect.", learnMoreURL: "https://en.wikipedia.org/wiki/Multiplier_(economics)"),

        // Finance - Short, punchy facts (IDs: finance_1 to finance_8)
        SharedFact(id: "finance_1", category: .finance, fact: "Compound interest: earn interest on your interest. Money grows faster over time.", learnMoreURL: "https://en.wikipedia.org/wiki/Compound_interest"),
        SharedFact(id: "finance_2", category: .finance, fact: "Don't put all eggs in one basket. Diversification reduces investment risk.", learnMoreURL: "https://en.wikipedia.org/wiki/Diversification_(finance)"),
        SharedFact(id: "finance_3", category: .finance, fact: "A bond = you loan money, they pay you interest. Lower risk than stocks.", learnMoreURL: "https://en.wikipedia.org/wiki/Bond_(finance)"),
        SharedFact(id: "finance_4", category: .finance, fact: "Stocks return ~7-10% yearly on average, but expect wild swings year to year.", learnMoreURL: "https://en.wikipedia.org/wiki/Stock_market"),
        SharedFact(id: "finance_5", category: .finance, fact: "Rule of 72: divide 72 by your interest rate = years to double your money.", learnMoreURL: "https://en.wikipedia.org/wiki/Rule_of_72"),
        SharedFact(id: "finance_6", category: .finance, fact: "Liquidity = how fast you can sell without losing value. Cash is most liquid.", learnMoreURL: "https://en.wikipedia.org/wiki/Market_liquidity"),
        SharedFact(id: "finance_7", category: .finance, fact: "P/E ratio: stock price ÷ earnings. High P/E might mean overvalued.", learnMoreURL: "https://en.wikipedia.org/wiki/Price%E2%80%93earnings_ratio"),
        SharedFact(id: "finance_8", category: .finance, fact: "Invest the same amount monthly. Buy more shares when prices drop.", learnMoreURL: "https://en.wikipedia.org/wiki/Dollar_cost_averaging"),

        // History - Short, punchy facts (IDs: history_1 to history_8)
        SharedFact(id: "history_1", category: .history, fact: "Adam Smith wrote 'Wealth of Nations' in 1776. Economics was born.", learnMoreURL: "https://en.wikipedia.org/wiki/The_Wealth_of_Nations"),
        SharedFact(id: "history_2", category: .history, fact: "Great Depression: 25% unemployment. Changed economics forever.", learnMoreURL: "https://en.wikipedia.org/wiki/Great_Depression"),
        SharedFact(id: "history_3", category: .history, fact: "Bretton Woods (1944): The US dollar became the world's currency.", learnMoreURL: "https://en.wikipedia.org/wiki/Bretton_Woods_system"),
        SharedFact(id: "history_4", category: .history, fact: "Germany 1923: A loaf of bread cost billions of marks. Hyperinflation.", learnMoreURL: "https://en.wikipedia.org/wiki/Hyperinflation_in_the_Weimar_Republic"),
        SharedFact(id: "history_5", category: .history, fact: "Tulip Mania (1637): History's first bubble. Flowers worth more than houses.", learnMoreURL: "https://en.wikipedia.org/wiki/Tulip_mania"),
        SharedFact(id: "history_6", category: .history, fact: "The Fed was created in 1913 after banking panics showed the need.", learnMoreURL: "https://en.wikipedia.org/wiki/Federal_Reserve"),
        SharedFact(id: "history_7", category: .history, fact: "2008 crash: Bad mortgages triggered the worst crisis since the 1930s.", learnMoreURL: "https://en.wikipedia.org/wiki/Financial_crisis_of_2007%E2%80%932008"),
        SharedFact(id: "history_8", category: .history, fact: "Keynes (1930s): Governments should spend more during recessions.", learnMoreURL: "https://en.wikipedia.org/wiki/John_Maynard_Keynes"),
    ]
}
