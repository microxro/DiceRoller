import SwiftUI

/// How many of one die type are waiting in the tray.
struct PoolEntry: Identifiable {
    let die: DieType
    let count: Int

    var id: Int { die.id }
}

/// Holds the dice the user has picked, the modifier, and the roll history.
@MainActor
final class DiceTray: ObservableObject {
    @Published private(set) var pool: [DieType: Int] = [:]
    @Published var modifier: Int = 0
    @Published private(set) var current: RollResult?
    @Published private(set) var history: [RollResult] = []

    private let historyLimit = 10

    /// Non-empty pool entries, in the order of `DieType.allCases`.
    var poolEntries: [PoolEntry] {
        DieType.allCases.compactMap { die in
            guard let count = pool[die], count > 0 else { return nil }
            return PoolEntry(die: die, count: count)
        }
    }

    var isPoolEmpty: Bool {
        poolEntries.isEmpty
    }

    /// Short description of the pool, such as "2d6 + 1d20".
    var poolNotation: String {
        poolEntries
            .map { "\($0.count)\($0.die.label)" }
            .joined(separator: " + ")
    }

    func count(of die: DieType) -> Int {
        pool[die] ?? 0
    }

    func add(_ die: DieType) {
        pool[die, default: 0] += 1
    }

    func remove(_ die: DieType) {
        guard let count = pool[die] else { return }
        if count <= 1 {
            pool[die] = nil
        } else {
            pool[die] = count - 1
        }
    }

    func roll() {
        guard !isPoolEmpty else { return }

        var rolls: [DieRoll] = []
        for entry in poolEntries {
            for _ in 0..<entry.count {
                rolls.append(DieRoll(die: entry.die, value: entry.die.roll()))
            }
        }

        let result = RollResult(rolls: rolls, modifier: modifier)
        current = result
        history.insert(result, at: 0)
        if history.count > historyLimit {
            history.removeLast(history.count - historyLimit)
        }
    }

    /// Clears the dice, the modifier and the current result. Roll history is kept.
    func clear() {
        pool = [:]
        modifier = 0
        current = nil
    }
}
