import Foundation

enum FactCategory: String, CaseIterable {
    case microeconomics = "Microeconomics"
    case macroeconomics = "Macroeconomics"
    case finance = "Finance"
    case history = "History"
}

struct EconomicsFact: Identifiable {
    let id = UUID()
    let category: FactCategory
    let fact: String
    let learnMoreURL: String?
}
