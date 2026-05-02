import SwiftUI

struct WatchBreathingView: View {
    @ObservedObject var vm: BreathingViewModel

    private let ringSize: CGFloat  = 140
    private let lineWidth: CGFloat = 8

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
            // Use fallback gradient – no AsyncImage on Watch
            vm.selectedTheme.fallbackGradient
                .ignoresSafeArea()

            VStack(spacing: 6) {
                // Round badge
                if vm.session.totalRounds > 0 && vm.isRunning {
                    Text("\(vm.currentRound)/\(vm.session.totalRounds)")
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(.ultraThinMaterial, in: Capsule())
                }

                // Indicator
                switch vm.indicatorStyle {
                case .ring:
                    ZStack {
                        Circle()
                            .stroke(Color.white.opacity(0.15), lineWidth: lineWidth)
                            .frame(width: ringSize, height: ringSize)

                        Circle()
                            .trim(from: 0, to: vm.ringProgress)
                            .stroke(phaseColor, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                            .frame(width: ringSize, height: ringSize)
                            .rotationEffect(.degrees(-90))
                            .animation(.linear(duration: 0.02), value: vm.ringProgress)

                        // SVG can't render on Watch; use SF Symbol placeholder
                        Image(systemName: "lungs.fill")
                            .font(.system(size: 36))
                            .foregroundStyle(phaseColor.opacity(0.55 + 0.45 * vm.ringProgress))
                            .scaleEffect(0.72 + 0.28 * vm.ringProgress)
                            .animation(.linear(duration: 0.02), value: vm.ringProgress)
                    }
                    .frame(width: ringSize, height: ringSize)

                case .bar:
                    VStack(spacing: 6) {
                        Text(vm.currentPhase.rawValue)
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundStyle(.white)

                        GeometryReader { geo in
                            ZStack(alignment: .leading) {
                                Capsule().fill(Color.white.opacity(0.15))
                                Capsule()
                                    .fill(phaseColor)
                                    .frame(width: max(0, geo.size.width * vm.ringProgress))
                                    .animation(.linear(duration: 0.02), value: vm.ringProgress)
                            }
                        }
                        .frame(height: 16)
                        .padding(.horizontal, 8)
                    }
                }

                Text(vm.currentPhase.rawValue)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(.white)

                // Start / Stop
                Button(action: vm.toggle) {
                    Text(vm.isRunning ? "Stop" : "Start")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 6)
                        .background(
                            vm.isRunning ? Color.red.opacity(0.85) : vm.selectedTheme.accent,
                            in: Capsule()
                        )
                }
                .buttonStyle(.plain)
                .padding(.horizontal, 8)
            }
            .padding(.vertical, 8)
        }
    }
}

#Preview {
    WatchBreathingView(vm: BreathingViewModel())
        .frame(width: 184, height: 224)
}
