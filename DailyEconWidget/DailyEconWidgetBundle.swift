import WidgetKit
import SwiftUI

@main
struct DailyEconWidgetBundle: WidgetBundle {
    var body: some Widget {
        DailyFactWidget()
        StreakWidget()
    }
}
