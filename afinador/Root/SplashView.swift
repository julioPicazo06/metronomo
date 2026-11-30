import SwiftUI
import UIKit

// MARK: - SplashView
// Continues LaunchScreen using the same bundle PNG + aspectFill so size does not jump.

struct SplashView: View {
    private static let turquoise = Color(red: 43 / 255, green: 198 / 255, blue: 196 / 255)

    var body: some View {
        ZStack {
            Self.turquoise.ignoresSafeArea()
            if let uiImage = UIImage(named: "LaunchBackground") {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
            }
        }
        .accessibilityHidden(true)
    }
}

#Preview {
    SplashView()
}
