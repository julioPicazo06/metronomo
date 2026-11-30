import SwiftUI
import UIKit

// MARK: - RootController (Controller)
// App shell: TabView + shared AppSettingsStore.
// Tabs: 0 Tuner, 1 Metronome, 2 Settings. Last tab is persisted.
// LaunchScreen → SplashView (same LaunchBackground.png) for a fixed brand beat, then tabs.

struct RootController: View {
    private static let splashDurationNanoseconds: UInt64 = 3_000_000_000

    @State private var settings = AppSettingsStore()
    @State private var selectedTab = 0
    @State private var showsSplash = true
    @State private var isAppReady = false

    var body: some View {
        ZStack {
            TabView(selection: $selectedTab) {
                TunerController(
                    settings: settings,
                    isActive: isAppReady && selectedTab == 0
                )
                .tabItem {
                    Label(AppCopy.Tab.tuner, systemImage: "tuningfork")
                }
                .tag(0)

                MetronomeController(settings: settings, isActive: selectedTab == 1)
                    .tabItem {
                        Label(AppCopy.Tab.metronome, systemImage: "metronome")
                    }
                    .tag(1)

                SettingsController(settings: settings)
                    .tabItem {
                        Label(AppCopy.Tab.settings, systemImage: "gearshape")
                    }
                    .tag(2)
            }
            .tint(AppTheme.success)
            .preferredColorScheme(.dark)
            .opacity(showsSplash ? 0 : 1)

            if showsSplash {
                SplashView()
                    .transition(.identity)
                    .zIndex(1)
            }
        }
        .onAppear {
            configureTabBar()
            selectedTab = settings.lastTabIndex
            applyIdleTimer()
            Task { @MainActor in
                try? await Task.sleep(nanoseconds: Self.splashDurationNanoseconds)
                showsSplash = false
                isAppReady = true
            }
        }
        .onChange(of: selectedTab) { _, newValue in
            settings.lastTabIndex = newValue
        }
        .onChange(of: settings.keepScreenAwake) { _, _ in
            applyIdleTimer()
        }
    }

    private func applyIdleTimer() {
        UIApplication.shared.isIdleTimerDisabled = settings.keepScreenAwake
    }

    private func configureTabBar() {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(red: 16 / 255, green: 23 / 255, blue: 27 / 255, alpha: 1)
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }
}

#Preview {
    RootController()
}
