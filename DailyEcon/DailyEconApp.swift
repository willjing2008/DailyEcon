import SwiftUI
import WidgetKit
import Firebase

@main
struct DailyEconApp: App {
    @AppStorage("isLoggedIn") private var isLoggedIn = false
    @State private var deepLinkFactId: String?
    @State private var selectedTab = 0
    @Environment(\.scenePhase) private var scenePhase

    init() {
        // Initialize Firebase
        FirebaseService.configure()
    }

    var body: some Scene {
        WindowGroup {
            // Always show main content - login is optional for cloud sync features
            MainTabView(isLoggedIn: $isLoggedIn, selectedTab: $selectedTab, deepLinkFactId: $deepLinkFactId)
                .onOpenURL { url in
                    handleDeepLink(url)
                }
        }
        .onChange(of: scenePhase) { _, newPhase in
            handleScenePhaseChange(newPhase)
        }
    }

    private func handleScenePhaseChange(_ phase: ScenePhase) {
        switch phase {
        case .active:
            // App came to foreground - check for cloud updates
            Task {
                await SyncManager.shared.appDidEnterForeground()
            }
        case .background:
            // App going to background - final sync
            Task {
                await SyncManager.shared.appWillEnterBackground()
            }
        default:
            break
        }
    }

    private func handleDeepLink(_ url: URL) {
        // Handle widget deep links: dailyecon://fact/{factId}
        guard url.scheme == "dailyecon" else { return }

        if url.host == "fact" {
            // Extract fact ID from path
            let factId = url.pathComponents.dropFirst().first
            deepLinkFactId = factId
            selectedTab = 0 // Switch to Daily Fact tab
        } else if url.host == "streak" {
            selectedTab = 3 // Switch to Profile tab to see streak
        }
    }
}
