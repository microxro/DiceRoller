import SwiftUI

/// Shared card look: a soft, translucent panel.
extension View {
    func cardStyle() -> some View {
        self
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .fill(Theme.cardFill)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20, style: .continuous)
                            .stroke(Theme.gold.opacity(0.35), lineWidth: 1)
                    )
            )
    }
}

/// Gives the die tiles a gentle press effect.
struct DieTileStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.94 : 1)
            .animation(.spring(response: 0.25, dampingFraction: 0.6), value: configuration.isPressed)
    }
}

/// A tappable tile for one die type. Tapping adds that die to the roll.
struct DieTile: View {
    let die: DieType
    let count: Int
    let onAdd: () -> Void

    var body: some View {
        Button(action: onAdd) {
            ZStack {
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(die.color.gradient)
                    .shadow(color: die.color.opacity(0.35), radius: 8, y: 4)
                Text(die.label)
                    .font(.system(size: 24, weight: .heavy, design: .rounded))
                    .foregroundStyle(Color.white)
            }
            .frame(height: 76)
            .overlay(alignment: .topTrailing) {
                if count > 0 {
                    Text("\(count)")
                        .font(.caption.bold())
                        .foregroundStyle(Color.black)
                        .padding(.horizontal, 7)
                        .padding(.vertical, 3)
                        .background(Capsule().fill(Color.white))
                        .offset(x: 6, y: -6)
                }
            }
        }
        .buttonStyle(DieTileStyle())
        .accessibilityLabel("Add a \(die.label)")
        .accessibilityValue(count > 0 ? "\(count) in roll" : "")
    }
}

/// A chip in the tray showing a group of dice. Tapping removes one of them.
struct PoolChip: View {
    let entry: PoolEntry
    let onRemove: () -> Void

    var body: some View {
        Button(action: onRemove) {
            HStack(spacing: 6) {
                Text("\(entry.count)×\(entry.die.label)")
                    .font(.system(.body, design: .rounded).weight(.bold))
                Image(systemName: "xmark.circle.fill")
                    .foregroundStyle(Theme.muted)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Capsule().fill(entry.die.color.opacity(0.35)))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Remove one \(entry.die.label)")
    }
}

/// One rolled die, with crits highlighted on the d20.
struct DieResultChip: View {
    let roll: DieRoll

    private var valueColor: Color {
        if roll.isNaturalTwenty { return Color.yellow }
        if roll.isNaturalOne { return Color(red: 1.0, green: 0.45, blue: 0.45) }
        return Theme.parchment
    }

    private var borderColor: Color {
        if roll.isNaturalTwenty { return Color.yellow.opacity(0.8) }
        if roll.isNaturalOne { return Color(red: 1.0, green: 0.45, blue: 0.45).opacity(0.8) }
        return Color.clear
    }

    var body: some View {
        VStack(spacing: 4) {
            Text("\(roll.value)")
                .font(.system(size: 26, weight: .bold, design: .serif))
                .monospacedDigit()
                .foregroundStyle(valueColor)
            Text(roll.die.label)
                .font(.caption2.bold())
                .foregroundStyle(Theme.muted)
        }
        .frame(minWidth: 64, minHeight: 64)
        .padding(8)
        .background(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(roll.die.color.opacity(0.2))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(borderColor, lineWidth: 2)
        )
    }
}
