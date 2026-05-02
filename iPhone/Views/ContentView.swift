import SwiftUI

struct ContentView: View {
    @StateObject private var vm = BreathingViewModel()
    @State private var showSettings = false

    var body: some View {
        ZStack {
            // Full-screen themed background
            LandscapeView(theme: vm.selectedTheme)

            VStack(spacing: 24) {
                // MARK: Top bar
                HStack {
                    if vm.session.totalRounds > 0 && vm.isRunning {
                        roundPill
                    }
                    Spacer()
                    Button {
                        showSettings = true
                    } label: {
                        Image(systemName: "gearshape.fill")
                            .font(.title2)
                            .foregroundStyle(.white)
                            .padding(10)
                            .background(.ultraThinMaterial, in: Circle())
                    }
                }
                .padding(.horizontal)
                .padding(.top, 8)

                Spacer()

                // MARK: Indicator
                Group {
                    switch vm.indicatorStyle {
                    case .ring: BreathingRingView(vm: vm)
                    case .bar:  BreathingBarView(vm: vm)
                    }
                }

                Spacer()

                // MARK: Phase chips
                phaseChips

                // MARK: Start / Stop
                Button(action: vm.toggle) {
                    Text(vm.isRunning ? "Stop" : "Start")
                        .font(.title3.weight(.semibold))
                        .foregroundStyle(.white)
                        .frame(width: 140, height: 50)
                        .background(vm.isRunning ? Color.red.opacity(0.85) : vm.selectedTheme.accent,
                                    in: Capsule())
                }
                .padding(.bottom, 40)
            }
        }
        .sheet(isPresented: $showSettings) {
            SettingsView(vm: vm)
        }
    }

    // MARK: - Sub-views

    private var roundPill: some View {
        Text("Round \(vm.currentRound) / \(vm.session.totalRounds)")
            .font(.caption.weight(.semibold))
            .foregroundStyle(.white)
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(.ultraThinMaterial, in: Capsule())
    }

    private var phaseChips: some View {
        HStack(spacing: 8) {
            chip(label: "Inhale", phase: .inhale)

            // "+Second inhale" chip only when double inhale is on
            if vm.session.doubleInhaleEnabled {
                Image(systemName: "plus")
                    .font(.caption2.weight(.bold))
                    .foregroundStyle(.white.opacity(0.6))
                chip(label: "Again", phase: .inhale2)
            }

            chip(label: "Hold", phase: .inhaleHold)
            chip(label: "Exhale", phase: .exhale)
            chip(label: "Hold", phase: .exhaleHold)
        }
    }

    private func chip(label: String, phase: BreathPhase) -> some View {
        Text(label)
            .font(.caption.weight(.medium))
            .foregroundStyle(vm.currentPhase == phase && vm.isRunning ? .black : .white)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(
                Capsule().fill(
                    vm.currentPhase == phase && vm.isRunning
                        ? vm.selectedTheme.accent
                        : Color.white.opacity(0.18)
                )
            )
    }
}

#Preview {
    ContentView()
}
