import SwiftUI

struct BreathingRingView: View {
    @ObservedObject var vm: BreathingViewModel

    private let ringSize: CGFloat   = 260
    private let lineWidth: CGFloat  = 14
    private let lungSize: CGFloat   = 152

    private var phaseColor: Color {
        switch vm.currentPhase {
        case .inhale:      return .blue
        case .inhale2:     return Color(hex: "00AACC")
        case .inhaleHold:  return .cyan
        case .exhale:      return .indigo
        case .exhaleHold:  return .purple
        }
    }

    var body: some View {
        ZStack {
            // Track
            Circle()
                .stroke(Color.white.opacity(0.15), lineWidth: lineWidth)
                .frame(width: ringSize, height: ringSize)

            // Progress arc
            Circle()
                .trim(from: 0, to: vm.ringProgress)
                .stroke(phaseColor, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .frame(width: ringSize, height: ringSize)
                .rotationEffect(.degrees(-90))
                .animation(.linear(duration: 0.02), value: vm.ringProgress)

            // Lung illustration
            LungDetailView(ringProgress: vm.ringProgress)
                .frame(width: lungSize, height: lungSize)

            // Phase label pinned below the lung
            VStack {
                Spacer()
                Text(vm.currentPhase.rawValue)
                    .font(.headline)
                    .foregroundStyle(.white)
                    .padding(.bottom, 24)
            }
            .frame(width: ringSize, height: ringSize)
        }
        .frame(width: ringSize, height: ringSize)
    }
}

#Preview {
    BreathingRingView(vm: BreathingViewModel())
        .background(Color.black)
}
