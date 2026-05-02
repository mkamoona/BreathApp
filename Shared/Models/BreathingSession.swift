import Foundation

enum BreathPhase: String, CaseIterable {
    case inhale = "Inhale"
    case inhale2 = "Again"
    case inhaleHold = "Hold"
    case exhale = "Exhale"
    case exhaleHold = "Hold"
}

struct BreathingSession {
    var inhaleDuration: Double = 4
    var inhaleHoldDuration: Double = 3
    var exhaleDuration: Double = 6
    var exhaleHoldDuration: Double = 4
    var totalRounds: Int = 0
    var doubleInhaleEnabled: Bool = false
    var secondInhaleDuration: Double = 1

    static let defaultSession = BreathingSession()

    var cycleDuration: Double {
        var total = inhaleDuration + inhaleHoldDuration + exhaleDuration + exhaleHoldDuration
        if doubleInhaleEnabled { total += secondInhaleDuration }
        return total
    }

    var phases: [BreathPhase] {
        var list: [BreathPhase] = [.inhale]
        if doubleInhaleEnabled { list.append(.inhale2) }
        list.append(.inhaleHold)
        list.append(.exhale)
        list.append(.exhaleHold)
        return list
    }
}
