import SwiftUI

struct LandscapeView: View {
    let theme: AppTheme

    var body: some View {
        ZStack {
            if let url = theme.photoURL {
                AsyncImage(url: url) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                    default:
                        theme.fallbackGradient
                    }
                }
            } else {
                theme.fallbackGradient
            }

            // Dark vignette: 0.38 top → 0.22 mid → 0.62 bottom
            LinearGradient(
                stops: [
                    .init(color: Color.black.opacity(0.38), location: 0.0),
                    .init(color: Color.black.opacity(0.22), location: 0.5),
                    .init(color: Color.black.opacity(0.62), location: 1.0)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        }
        .ignoresSafeArea()
        .allowsHitTesting(false)
    }
}

#Preview {
    LandscapeView(theme: .forest)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
}
