import WidgetKit
import SwiftUI

// MARK: - Timeline Entry

struct StreakEntry: TimelineEntry {
    let date: Date
    let streak: Int
    let factsReadToday: Int
    let totalFactsRead: Int
}

// MARK: - Timeline Provider

struct StreakProvider: TimelineProvider {
    func placeholder(in context: Context) -> StreakEntry {
        StreakEntry(date: Date(), streak: 7, factsReadToday: 3, totalFactsRead: 42)
    }

    func getSnapshot(in context: Context, completion: @escaping (StreakEntry) -> Void) {
        let entry = StreakEntry(
            date: Date(),
            streak: SharedDataManager.shared.currentStreak,
            factsReadToday: SharedDataManager.shared.factsReadToday,
            totalFactsRead: SharedDataManager.shared.totalFactsRead
        )
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<StreakEntry>) -> Void) {
        let currentDate = Date()
        let calendar = Calendar.current

        let entry = StreakEntry(
            date: currentDate,
            streak: SharedDataManager.shared.currentStreak,
            factsReadToday: SharedDataManager.shared.factsReadToday,
            totalFactsRead: SharedDataManager.shared.totalFactsRead
        )

        // Refresh every hour to catch day changes
        let nextHour = calendar.date(byAdding: .hour, value: 1, to: currentDate)!

        let timeline = Timeline(entries: [entry], policy: .after(nextHour))
        completion(timeline)
    }
}

// MARK: - Widget Views

struct SmallStreakView: View {
    let entry: StreakEntry

    private var widgetURL: URL {
        URL(string: "dailyecon://streak")!
    }

    var body: some View {
        VStack(spacing: 8) {
            Spacer()

            // Flame icon
            Image(systemName: entry.streak > 0 ? "flame.fill" : "flame")
                .font(.system(size: 44))
                .foregroundStyle(
                    entry.streak > 0 ?
                    LinearGradient(colors: [.orange, .red], startPoint: .top, endPoint: .bottom) :
                    LinearGradient(colors: [.gray, .gray], startPoint: .top, endPoint: .bottom)
                )

            // Streak number
            Text("\(entry.streak)")
                .font(.system(size: 36, weight: .bold, design: .rounded))
                .foregroundColor(.primary)

            Text("day streak")
                .font(.caption)
                .foregroundColor(.secondary)

            Spacer()
        }
        .frame(maxWidth: .infinity)
        .widgetURL(widgetURL)
        .containerBackground(for: .widget) {
            Color(.systemBackground)
        }
    }
}

struct MediumStreakView: View {
    let entry: StreakEntry

    private var widgetURL: URL {
        URL(string: "dailyecon://streak")!
    }

    var body: some View {
        HStack(spacing: 20) {
            // Streak section
            VStack(spacing: 4) {
                Image(systemName: entry.streak > 0 ? "flame.fill" : "flame")
                    .font(.system(size: 36))
                    .foregroundStyle(
                        entry.streak > 0 ?
                        LinearGradient(colors: [.orange, .red], startPoint: .top, endPoint: .bottom) :
                        LinearGradient(colors: [.gray, .gray], startPoint: .top, endPoint: .bottom)
                    )

                Text("\(entry.streak)")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundColor(.primary)

                Text("day streak")
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity)

            Divider()
                .frame(height: 80)

            // Stats section
            VStack(alignment: .leading, spacing: 12) {
                StatRow(icon: "book.fill", label: "Today", value: "\(entry.factsReadToday)", color: .blue)
                StatRow(icon: "chart.line.uptrend.xyaxis", label: "Total", value: "\(entry.totalFactsRead)", color: Color(red: 0.2, green: 0.55, blue: 0.5))
            }
            .frame(maxWidth: .infinity)
        }
        .padding(16)
        .widgetURL(widgetURL)
        .containerBackground(for: .widget) {
            Color(.systemBackground)
        }
    }
}

struct StatRow: View {
    let icon: String
    let label: String
    let value: String
    let color: Color

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .font(.subheadline)
                .foregroundColor(color)
                .frame(width: 20)

            VStack(alignment: .leading, spacing: 0) {
                Text(value)
                    .font(.headline)
                    .foregroundColor(.primary)
                Text(label)
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
        }
    }
}

// MARK: - Lock Screen Widgets

struct CircularStreakView: View {
    let entry: StreakEntry

    var body: some View {
        ZStack {
            AccessoryWidgetBackground()

            VStack(spacing: 0) {
                Image(systemName: "flame.fill")
                    .font(.system(size: 12))
                Text("\(entry.streak)")
                    .font(.system(size: 16, weight: .bold, design: .rounded))
            }
        }
    }
}

struct RectangularStreakView: View {
    let entry: StreakEntry

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: "flame.fill")
                .font(.title3)

            VStack(alignment: .leading, spacing: 0) {
                Text("\(entry.streak) day streak")
                    .font(.headline)
                Text("\(entry.factsReadToday) facts today")
                    .font(.caption)
            }
        }
    }
}

struct InlineStreakView: View {
    let entry: StreakEntry

    var body: some View {
        Text("🔥 \(entry.streak) day streak • \(entry.factsReadToday) facts today")
    }
}

// MARK: - Widget Definition

struct StreakWidget: Widget {
    let kind: String = "StreakWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: StreakProvider()) { entry in
            StreakWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Streak")
        .description("Track your daily learning streak.")
        .supportedFamilies([
            .systemSmall,
            .systemMedium,
            .accessoryCircular,
            .accessoryRectangular,
            .accessoryInline
        ])
    }
}

struct StreakWidgetEntryView: View {
    @Environment(\.widgetFamily) var family
    let entry: StreakEntry

    var body: some View {
        switch family {
        case .systemSmall:
            SmallStreakView(entry: entry)
        case .systemMedium:
            MediumStreakView(entry: entry)
        case .accessoryCircular:
            CircularStreakView(entry: entry)
        case .accessoryRectangular:
            RectangularStreakView(entry: entry)
        case .accessoryInline:
            InlineStreakView(entry: entry)
        default:
            SmallStreakView(entry: entry)
        }
    }
}

// MARK: - Previews

#Preview(as: .systemSmall) {
    StreakWidget()
} timeline: {
    StreakEntry(date: .now, streak: 7, factsReadToday: 3, totalFactsRead: 42)
}

#Preview(as: .systemMedium) {
    StreakWidget()
} timeline: {
    StreakEntry(date: .now, streak: 7, factsReadToday: 3, totalFactsRead: 42)
}

#Preview(as: .accessoryCircular) {
    StreakWidget()
} timeline: {
    StreakEntry(date: .now, streak: 7, factsReadToday: 3, totalFactsRead: 42)
}

#Preview(as: .accessoryRectangular) {
    StreakWidget()
} timeline: {
    StreakEntry(date: .now, streak: 7, factsReadToday: 3, totalFactsRead: 42)
}
