import SwiftUI
import AVFoundation

enum IndicatorStyle: String, CaseIterable, Identifiable {
    case ring = "Ring"
    case bar  = "Bar"
    var id: String { rawValue }
}

@MainActor
class BreathingViewModel: ObservableObject {
    @Published var session: BreathingSession = .defaultSession
    @Published var isRunning: Bool = false
    @Published var currentPhase: BreathPhase = .inhale
    @Published var phaseProgress: Double = 0
    @Published var ringProgress: Double = 0
    @Published var currentRound: Int = 0
    @Published var voiceEnabled: Bool = true
    @Published var indicatorStyle: IndicatorStyle = .ring
    @Published var selectedTheme: AppTheme = .alpineLake

    private var timer: Timer?
    private var phaseIndex: Int = 0
    private var phaseElapsed: Double = 0
    private let tickInterval: Double = 0.02
    private let synthesizer = AVSpeechSynthesizer()

    // MARK: - Public API

    func toggle() {
        isRunning ? stop() : start()
    }

    func stop() {
        timer?.invalidate()
        timer = nil
        isRunning = false
        phaseIndex = 0
        phaseElapsed = 0
        currentRound = 0
        currentPhase = session.phases[0]
        phaseProgress = 0
        ringProgress = 0
    }

    // MARK: - Private

    private func start() {
        isRunning = true
        phaseIndex = 0
        phaseElapsed = 0
        currentRound = 1
        currentPhase = session.phases[0]
        speakPhase(currentPhase)

        timer = Timer.scheduledTimer(withTimeInterval: tickInterval, repeats: true) { [weak self] _ in
            Task { @MainActor [weak self] in self?.tick() }
        }
    }

    private func tick() {
        let phases = session.phases
        let phase = phases[phaseIndex]
        let duration = duration(for: phase)

        phaseElapsed += tickInterval
        phaseProgress = min(phaseElapsed / duration, 1.0)
        ringProgress = ringProgressValue(phase: phase, progress: phaseProgress)

        guard phaseElapsed >= duration else { return }

        phaseElapsed = 0
        phaseIndex += 1

        if phaseIndex >= phases.count {
            phaseIndex = 0
            currentRound += 1
            if session.totalRounds > 0 && currentRound > session.totalRounds {
                stop()
                return
            }
        }

        currentPhase = phases[phaseIndex]
        speakPhase(currentPhase)
    }

    private func duration(for phase: BreathPhase) -> Double {
        switch phase {
        case .inhale:      return session.inhaleDuration
        case .inhale2:     return session.secondInhaleDuration
        case .inhaleHold:  return session.inhaleHoldDuration
        case .exhale:      return session.exhaleDuration
        case .exhaleHold:  return session.exhaleHoldDuration
        }
    }

    private func ringProgressValue(phase: BreathPhase, progress: Double) -> Double {
        switch phase {
        case .inhale:
            return session.doubleInhaleEnabled ? progress * 0.75 : progress
        case .inhale2:
            return 0.75 + progress * 0.25
        case .inhaleHold:
            return 1.0
        case .exhale:
            return 1.0 - progress
        case .exhaleHold:
            return 0.0
        }
    }

    private func speakPhase(_ phase: BreathPhase) {
        guard voiceEnabled else { return }
        let utterance = AVSpeechUtterance(string: phase.rawValue)
        utterance.rate = 0.5
        synthesizer.speak(utterance)
    }
}
