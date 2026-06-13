import Foundation

enum FactCategory: String, CaseIterable {
    case microeconomics = "Microeconomics"
    case macroeconomics = "Macroeconomics"
    case finance = "Finance"
    case history = "History"
}

struct EconomicsFact: Identifiable {
    let id: String
    let category: FactCategory
    let fact: String
    let learnMoreURL: String?

    init(id: String, category: FactCategory, fact: String, learnMoreURL: String? = nil) {
        self.id = id
        self.category = category
        self.fact = fact
        self.learnMoreURL = learnMoreURL
    }
}
