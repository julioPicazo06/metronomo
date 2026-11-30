import SwiftUI

// MARK: - MetronomeController (Controller)
// Injects ClickPlayer + HapticPlayer. Leaving the tab calls disappear() → stop clicks.
// ModelView is created lazily so the first frame (and LaunchScreen handoff) stays light.

struct MetronomeController: View {
    let settings: AppSettingsStore
    var isActive: Bool = true
    @State private var modelView: MetronomeModelView?

    var body: some View {
        Group {
            if let modelView {
                MetronomeView(modelView: modelView)
                    .onChange(of: isActive) { _, active in
                        if !active {
                            modelView.disappear()
                        }
                    }
            } else {
                AppTheme.canvas.ignoresSafeArea()
            }
        }
        .task {
            if modelView == nil {
                modelView = MetronomeModelView(
                    player: ClickPlayer(),
                    haptics: HapticPlayer(),
                    settings: settings
                )
            }
        }
    }
}
