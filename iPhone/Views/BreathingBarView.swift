import SwiftUI

struct BreathingBarView: View {
    @ObservedObject var vm: BreathingViewModel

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
        VStack(spacing: 12) {
            Text(vm.currentPhase.rawValue)
                .font(.headline)
                .foregroundStyle(.white)

            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Color.white.opacity(0.15))
                    Capsule()
                        .fill(phaseColor)
                        .frame(width: max(0, geo.size.width * vm.ringProgress))
                        .animation(.linear(duration: 0.02), value: vm.ringProgress)
                }
            }
            .frame(height: 28)
        }
        .padding(.horizontal, 32)
    }
}

#Preview {
    BreathingBarView(vm: BreathingViewModel())
        .frame(height: 80)
        .background(Color.black)
}
