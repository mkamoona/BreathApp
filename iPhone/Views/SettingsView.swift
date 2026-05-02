import SwiftUI

struct SettingsView: View {
    @ObservedObject var vm: BreathingViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Form {
                // MARK: Background
                Section("Background") {
                    LazyVGrid(columns: Array(repeating: .init(.flexible()), count: 3), spacing: 12) {
                        ForEach(AppTheme.allCases) { theme in
                            themeSwatchButton(theme)
                        }
                    }
                    .padding(.vertical, 4)
                }

                // MARK: Indicator
                Section("Indicator") {
                    Picker("Style", selection: $vm.indicatorStyle) {
                        ForEach(IndicatorStyle.allCases) { style in
                            Text(style.rawValue).tag(style)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                // MARK: Voice
                Section("Voice") {
                    Toggle("Voice cues", isOn: $vm.voiceEnabled)
                }

                // MARK: Durations
                Section("Durations") {
                    durationStepper("Inhale", value: $vm.session.inhaleDuration)
                    durationStepper("Inhale Hold", value: $vm.session.inhaleHoldDuration)
                    durationStepper("Exhale", value: $vm.session.exhaleDuration)
                    durationStepper("Exhale Hold", value: $vm.session.exhaleHoldDuration)
                }

                // MARK: Double Inhale
                Section("Double Inhale (Physiological Sigh)") {
                    Toggle("Enable", isOn: $vm.session.doubleInhaleEnabled)
                    if vm.session.doubleInhaleEnabled {
                        durationStepper("2nd Inhale", value: $vm.session.secondInhaleDuration)
                    }
                }

                // MARK: Rounds
                Section {
                    Stepper(
                        value: $vm.session.totalRounds,
                        in: 0...99
                    ) {
                        HStack {
                            Text("Rounds")
                            Spacer()
                            Text(vm.session.totalRounds == 0 ? "∞" : "\(vm.session.totalRounds)")
                                .foregroundStyle(.secondary)
                        }
                    }
                } footer: {
                    if vm.session.totalRounds > 0 {
                        let total = vm.session.cycleDuration * Double(vm.session.totalRounds)
                        Text("Estimated time: \(formattedTime(total))")
                    } else {
                        Text("Infinite – tap Stop to end")
                    }
                }

                // MARK: Reset
                Section {
                    Button(role: .destructive) {
                        vm.session = .defaultSession
                    } label: {
                        Label("Reset to defaults", systemImage: "arrow.counterclockwise")
                    }
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }

    // MARK: Helpers

    @ViewBuilder
    private func themeSwatchButton(_ theme: AppTheme) -> some View {
        Button {
            vm.selectedTheme = theme
        } label: {
            ZStack {
                LandscapeView(theme: theme)
                    .frame(width: 72, height: 72)
                    .clipShape(RoundedRectangle(cornerRadius: 10))

                VStack {
                    Spacer()
                    Image(systemName: theme.symbol)
                        .foregroundStyle(theme.accent)
                        .font(.system(size: 18, weight: .semibold))
                        .shadow(radius: 2)
                }
                .padding(.bottom, 6)
            }
            .frame(width: 72, height: 72)
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .strokeBorder(
                        vm.selectedTheme == theme ? theme.accent : Color.clear,
                        lineWidth: 3
                    )
            )
        }
        .buttonStyle(.plain)
    }

    @ViewBuilder
    private func durationStepper(_ label: String, value: Binding<Double>) -> some View {
        Stepper(
            value: value,
            in: 1...30,
            step: 1
        ) {
            HStack {
                Text(label)
                Spacer()
                Text("\(Int(value.wrappedValue))s")
                    .foregroundStyle(.secondary)
                    .monospacedDigit()
            }
        }
    }

    private func formattedTime(_ seconds: Double) -> String {
        let total = Int(seconds)
        let m = total / 60
        let s = total % 60
        return m > 0 ? "\(m)m \(s)s" : "\(s)s"
    }
}

#Preview {
    SettingsView(vm: BreathingViewModel())
}
