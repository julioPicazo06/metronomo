import SwiftUI

// MARK: - TunerController (Controller)
// Wires real audio: PitchDetector + MicrophonePermission + HapticPlayer + AppSettingsStore.
// Tests inject fakes into TunerModelView directly — they never instantiate this type.
// ModelView is created on first appear so LaunchScreen can dismiss sooner.

struct TunerController: View {
    let settings: AppSettingsStore
    var isActive: Bool = true
    @State private var modelView: TunerModelView?

    var body: some View {
        Group {
            if let modelView {
                TunerView(modelView: modelView)
                    .onAppear {
                        if isActive { modelView.appear() }
                    }
                    .onChange(of: isActive) { _, active in
                        if active {
                            modelView.appear()
                        } else {
                            modelView.disappear()
                        }
                    }
            } else {
                AppTheme.canvas.ignoresSafeArea()
            }
        }
        .task {
            if modelView == nil {
                modelView = TunerModelView(
                    detector: PitchDetector(),
                    permission: MicrophonePermission(),
                    opener: SystemOpener(),
                    haptics: HapticPlayer(),
                    settings: settings
                )
            }
        }
    }
}
