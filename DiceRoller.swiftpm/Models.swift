import SwiftUI

/// The polyhedral dice available in the tray.
enum DieType: Int, CaseIterable, Identifiable {
    case d4 = 4
    case d6 = 6
    case d8 = 8
    case d10 = 10
    case d12 = 12
    case d20 = 20
    case d100 = 100

    var id: Int { rawValue }
    var sides: Int { rawValue }
    var label: String { "d\(rawValue)" }

    /// Original accent colours for each die.
    var color: Color {
        switch self {
        case .d4: return Color(red: 0.90, green: 0.34, blue: 0.22)
        case .d6: return Color(red: 0.95, green: 0.66, blue: 0.14)
        case .d8: return Color(red: 0.55, green: 0.78, blue: 0.45)
        case .d10: return Color(red: 0.18, green: 0.72, blue: 0.68)
        case .d12: return Color(red: 0.25, green: 0.52, blue: 0.95)
        case .d20: return Color(red: 0.55, green: 0.32, blue: 0.90)
        case .d100: return Color(red: 0.90, green: 0.30, blue: 0.48)
        }
    }

    /// Rolls this die once, returning a value from 1 to the number of sides.
    func roll() -> Int {
        Int.random(in: 1...sides)
    }
}

/// A single die that was rolled, with its face value.
struct DieRoll: Identifiable {
    let id = UUID()
    let die: DieType
    let value: Int

    var isNaturalTwenty: Bool { die == .d20 && value == 20 }
    var isNaturalOne: Bool { die == .d20 && value == 1 }
}

/// One full roll: every die in the pool plus the modifier.
struct RollResult: Identifiable {
    let id = UUID()
    let rolls: [DieRoll]
    let modifier: Int

    var diceTotal: Int {
        rolls.reduce(0) { $0 + $1.value }
    }

    var total: Int {
        diceTotal + modifier
    }

    /// Notation such as "2d6 + 1d20 + 3".
    var notation: String {
        var parts: [String] = []
        for die in DieType.allCases {
            let count = rolls.filter { $0.die == die }.count
            if count > 0 {
                parts.append("\(count)\(die.label)")
            }
        }
        var text = parts.joined(separator: " + ")
        if modifier > 0 {
            text += " + \(modifier)"
        } else if modifier < 0 {
            text += " - \(-modifier)"
        }
        return text
    }
}
