import WidgetKit
import SwiftUI

// MARK: - Timeline Entry

struct DailyFactEntry: TimelineEntry {
    let date: Date
    let fact: SharedFact
    let streak: Int
}

// MARK: - Timeline Provider

struct DailyFactProvider: TimelineProvider {
    func placeholder(in context: Context) -> DailyFactEntry {
        DailyFactEntry(
            date: Date(),
            fact: SharedFactsData.facts[0],
            streak: 7
        )
    }

    func getSnapshot(in context: Context, completion: @escaping (DailyFactEntry) -> Void) {
        let entry = DailyFactEntry(
            date: Date(),
            fact: SharedDataManager.shared.getDailyFact(),
            streak: SharedDataManager.shared.currentStreak
        )
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<DailyFactEntry>) -> Void) {
        let currentDate = Date()
        let calendar = Calendar.current

        // Get today's fact
        let fact = SharedDataManager.shared.getDailyFact()
        let streak = SharedDataManager.shared.currentStreak

        // Create entry for now
        let entry = DailyFactEntry(date: currentDate, fact: fact, streak: streak)

        // Calculate next midnight for refresh
        let tomorrow = calendar.date(byAdding: .day, value: 1, to: calendar.startOfDay(for: currentDate))!

        let timeline = Timeline(entries: [entry], policy: .after(tomorrow))
        completion(timeline)
    }
}

// MARK: - Widget Views

struct SmallFactView: View {
    let entry: DailyFactEntry

    private var categoryColor: Color {
        switch entry.fact.category {
        case .microeconomics: return Color(red: 0.2, green: 0.6, blue: 0.4)
        case .macroeconomics: return Color(red: 0.2, green: 0.5, blue: 0.7)
        case .finance: return Color(red: 0.3, green: 0.7, blue: 0.5)
        case .history: return Color(red: 0.25, green: 0.55, blue: 0.65)
        }
    }

    private var categoryIcon: String {
        switch entry.fact.category {
        case .microeconomics: return "chart.bar.fill"
        case .macroeconomics: return "globe.americas.fill"
        case .finance: return "dollarsign.circle.fill"
        case .history: return "clock.fill"
        }
    }

    private var widgetURL: URL {
        URL(string: "dailyecon://fact/\(entry.fact.id)")!
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            // Compact header with category icon and streak
            HStack(spacing: 6) {
                Image(systemName: categoryIcon)
                    .font(.subheadline)
                    .foregroundColor(categoryColor)

                Text(entry.fact.category.rawValue)
                    .font(.caption2)
                    .fontWeight(.bold)
                    .foregroundColor(categoryColor)

                Spacer()

                if entry.streak > 0 {
                    HStack(spacing: 2) {
                        Image(systemName: "flame.fill")
                            .font(.caption2)
                        Text("\(entry.streak)")
                            .font(.caption2)
                            .fontWeight(.bold)
                    }
                    .foregroundColor(.orange)
                }
            }

            // Main fact text - larger and bolder for readability
            Text(entry.fact.fact)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(.primary)
                .lineLimit(5)
                .lineSpacing(2)
                .minimumScaleFactor(0.85)

            Spacer(minLength: 0)
        }
        .padding(12)
        .widgetURL(widgetURL)
        .containerBackground(for: .widget) {
            Color(.systemBackground)
        }
    }
}

struct MediumFactView: View {
    let entry: DailyFactEntry

    private var categoryColor: Color {
        switch entry.fact.category {
        case .microeconomics: return Color(red: 0.2, green: 0.6, blue: 0.4)
        case .macroeconomics: return Color(red: 0.2, green: 0.5, blue: 0.7)
        case .finance: return Color(red: 0.3, green: 0.7, blue: 0.5)
        case .history: return Color(red: 0.25, green: 0.55, blue: 0.65)
        }
    }

    private var categoryIcon: String {
        switch entry.fact.category {
        case .microeconomics: return "chart.bar.fill"
        case .macroeconomics: return "globe.americas.fill"
        case .finance: return "dollarsign.circle.fill"
        case .history: return "clock.fill"
        }
    }

    private var widgetURL: URL {
        URL(string: "dailyecon://fact/\(entry.fact.id)")!
    }

    var body: some View {
        HStack(spacing: 12) {
            // Left side - Category indicator
            VStack {
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(categoryColor.opacity(0.15))
                        .frame(width: 50, height: 50)

                    Image(systemName: categoryIcon)
                        .font(.title2)
                        .foregroundColor(categoryColor)
                }

                Text(entry.fact.category.rawValue)
                    .font(.caption2)
                    .fontWeight(.semibold)
                    .foregroundColor(categoryColor)
                    .lineLimit(1)

                Spacer()

                if entry.streak > 0 {
                    HStack(spacing: 2) {
                        Image(systemName: "flame.fill")
                            .font(.caption)
                        Text("\(entry.streak)")
                            .font(.caption)
                            .fontWeight(.bold)
                    }
                    .foregroundColor(.orange)
                }
            }
            .frame(width: 60)

            // Right side - Fact content
            VStack(alignment: .leading, spacing: 6) {
                Text("Today's Fact")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(.secondary)

                Text(entry.fact.fact)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(.primary)
                    .lineLimit(4)
                    .lineSpacing(2)
                    .minimumScaleFactor(0.9)

                Spacer(minLength: 0)

                Text("Tap to read more →")
                    .font(.caption2)
                    .foregroundColor(categoryColor)
            }
        }
        .padding(14)
        .widgetURL(widgetURL)
        .containerBackground(for: .widget) {
            Color(.systemBackground)
        }
    }
}

struct LargeFactView: View {
    let entry: DailyFactEntry

    private var categoryColor: Color {
        switch entry.fact.category {
        case .microeconomics: return Color(red: 0.2, green: 0.6, blue: 0.4)
        case .macroeconomics: return Color(red: 0.2, green: 0.5, blue: 0.7)
        case .finance: return Color(red: 0.3, green: 0.7, blue: 0.5)
        case .history: return Color(red: 0.25, green: 0.55, blue: 0.65)
        }
    }

    private var categoryIcon: String {
        switch entry.fact.category {
        case .microeconomics: return "chart.bar.fill"
        case .macroeconomics: return "globe.americas.fill"
        case .finance: return "dollarsign.circle.fill"
        case .history: return "clock.fill"
        }
    }

    private var widgetURL: URL {
        URL(string: "dailyecon://fact/\(entry.fact.id)")!
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Header with category badge
            HStack {
                HStack(spacing: 8) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 8)
                            .fill(categoryColor.opacity(0.15))
                            .frame(width: 36, height: 36)

                        Image(systemName: categoryIcon)
                            .font(.headline)
                            .foregroundColor(categoryColor)
                    }

                    VStack(alignment: .leading, spacing: 2) {
                        Text("Today's Fact")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        Text(entry.fact.category.rawValue)
                            .font(.subheadline)
                            .fontWeight(.bold)
                            .foregroundColor(categoryColor)
                    }
                }

                Spacer()

                if entry.streak > 0 {
                    VStack(alignment: .trailing, spacing: 2) {
                        HStack(spacing: 4) {
                            Image(systemName: "flame.fill")
                                .font(.subheadline)
                            Text("\(entry.streak)")
                                .font(.headline)
                                .fontWeight(.bold)
                        }
                        .foregroundColor(.orange)
                        Text("day streak")
                            .font(.caption2)
                            .foregroundColor(.secondary)
                    }
                }
            }

            Divider()

            // Main fact content - prominent and readable
            Text(entry.fact.fact)
                .font(.system(size: 18, weight: .medium))
                .foregroundColor(.primary)
                .lineSpacing(4)
                .fixedSize(horizontal: false, vertical: true)

            Spacer(minLength: 0)

            // Footer
            HStack {
                Image(systemName: "lightbulb.fill")
                    .font(.caption)
                    .foregroundColor(.yellow)
                Text("Daily Econ")
                    .font(.caption)
                    .foregroundColor(.secondary)

                Spacer()

                if entry.fact.learnMoreURL != nil {
                    HStack(spacing: 4) {
                        Text("Tap to learn more")
                            .font(.caption)
                        Image(systemName: "arrow.up.right")
                            .font(.caption2)
                    }
                    .foregroundColor(categoryColor)
                }
            }
        }
        .padding(16)
        .widgetURL(widgetURL)
        .containerBackground(for: .widget) {
            Color(.systemBackground)
        }
    }
}

// MARK: - Widget Definition

struct DailyFactWidget: Widget {
    let kind: String = "DailyFactWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: DailyFactProvider()) { entry in
            DailyFactWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Daily Fact")
        .description("Learn a new economics fact every day.")
        .supportedFamilies([.systemSmall, .systemMedium, .systemLarge])
    }
}

struct DailyFactWidgetEntryView: View {
    @Environment(\.widgetFamily) var family
    let entry: DailyFactEntry

    var body: some View {
        switch family {
        case .systemSmall:
            SmallFactView(entry: entry)
        case .systemMedium:
            MediumFactView(entry: entry)
        case .systemLarge:
            LargeFactView(entry: entry)
        default:
            SmallFactView(entry: entry)
        }
    }
}

// MARK: - Preview

#Preview(as: .systemSmall) {
    DailyFactWidget()
} timeline: {
    DailyFactEntry(date: .now, fact: SharedFactsData.facts[0], streak: 7)
}

#Preview(as: .systemMedium) {
    DailyFactWidget()
} timeline: {
    DailyFactEntry(date: .now, fact: SharedFactsData.facts[0], streak: 7)
}

#Preview(as: .systemLarge) {
    DailyFactWidget()
} timeline: {
    DailyFactEntry(date: .now, fact: SharedFactsData.facts[0], streak: 7)
}
