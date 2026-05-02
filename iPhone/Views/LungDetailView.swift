import SwiftUI

// lungs1.svg must be added to Assets.xcassets with "Preserve Vector Data" checked.
// Set rendering mode to "Original Image" so the colors in the SVG are preserved.
struct LungDetailView: View {
    let ringProgress: Double

    var body: some View {
        Image("lungs1")
            .resizable()
            .scaledToFit()
            .scaleEffect(0.58 + 0.38 * ringProgress)
            .opacity(0.55 + 0.45 * ringProgress)
            .animation(.linear(duration: 0.02), value: ringProgress)
    }
}

#Preview {
    LungDetailView(ringProgress: 0.7)
        .frame(width: 152, height: 152)
        .background(Color.black)
}
