import SwiftUI

struct ContentView: View {
    @StateObject private var tray = DiceTray()

    private let tileColumns = [GridItem(.adaptive(minimum: 96), spacing: 12)]

    var body: some View {
        ZStack {
            StoneBackground()

            ScrollView {
                VStack(spacing: 22) {
                    header
                    diceSection
                    traySection
                    actionButtons
                    if let result = tray.current {
                        ResultSection(result: result)
                            .transition(.scale(scale: 0.9).combined(with: .opacity))
                    }
                    if !tray.history.isEmpty {
                        historySection
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 20)
                .frame(maxWidth: 680)
                .frame(maxWidth: .infinity)
            }
        }
        .foregroundStyle(Theme.parchment)
        .preferredColorScheme(.dark)
    }

    // MARK: - Sections

    private var header: some View {
        VStack(spacing: 6) {
            Image(systemName: "flame.fill")
                .font(.title2)
                .foregroundStyle(Theme.gold)
                .shadow(color: Theme.gold.opacity(0.6), radius: 8)
            Text("Dice Tray")
                .font(.system(size: 34, weight: .bold, design: .serif))
                .foregroundStyle(Theme.parchment)
            RuneDivider(symbol: "shield.lefthalf.filled")
            Text("Tap dice to add them, then roll.")
                .font(.subheadline.italic())
                .foregroundStyle(Theme.muted)
        }
    }

    private var diceSection: some View {
        LazyVGrid(columns: tileColumns, spacing: 12) {
            ForEach(DieType.allCases) { die in
                DieTile(die: die, count: tray.count(of: die)) {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                        tray.add(die)
                    }
                }
            }
        }
    }

    private var traySection: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Your roll")
                .font(.system(.headline, design: .serif))

            if tray.isPoolEmpty {
                Text("No dice yet. Tap a die above to add it.")
                    .font(.subheadline)
                    .foregroundStyle(Theme.muted)
            } else {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(tray.poolEntries) { entry in
                            PoolChip(entry: entry) {
                                withAnimation {
                                    tray.remove(entry.die)
                                }
                            }
                        }
                    }
                }
                Text("Tap a chip to take one die out.")
                    .font(.caption)
                    .foregroundStyle(Theme.parchment.opacity(0.5))
            }

            Divider().overlay(Theme.gold.opacity(0.3))

            HStack {
                Text("Modifier")
                    .font(.headline)
                Spacer()
                Text(modifierText)
                    .font(.title3.bold().monospacedDigit())
                Stepper("Modifier", value: $tray.modifier, in: -20...20)
                    .labelsHidden()
            }
        }
        .cardStyle()
    }

    private var actionButtons: some View {
        HStack(spacing: 12) {
            Button {
                withAnimation {
                    tray.clear()
                }
            } label: {
                Label("Clear", systemImage: "arrow.counterclockwise")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.bordered)
            .controlSize(.large)
            .disabled(tray.isPoolEmpty && tray.modifier == 0 && tray.current == nil)

            Button {
                withAnimation(.spring(response: 0.4, dampingFraction: 0.6)) {
                    tray.roll()
                }
            } label: {
                Label(tray.current == nil ? "Roll" : "Roll again", systemImage: "dice.fill")
                    .font(.title3.bold())
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .tint(Theme.crimson)
            .foregroundStyle(Theme.parchment)
            .controlSize(.large)
            .disabled(tray.isPoolEmpty)
        }
    }

    private var historySection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Recent rolls")
                .font(.headline)
            ForEach(tray.history) { item in
                HStack {
                    Text(item.notation)
                        .font(.system(.subheadline, design: .monospaced))
                        .foregroundStyle(Theme.muted)
                    Spacer()
                    Text("\(item.total)")
                        .font(.headline.monospacedDigit())
                }
            }
        }
        .cardStyle()
    }

    private var modifierText: String {
        tray.modifier > 0 ? "+\(tray.modifier)" : "\(tray.modifier)"
    }
}

/// Shows the total for the latest roll, with each die below it.
struct ResultSection: View {
    let result: RollResult

    private let chipColumns = [GridItem(.adaptive(minimum: 80), spacing: 10)]

    var body: some View {
        VStack(spacing: 14) {
            Text("Total")
                .font(.subheadline.bold())
                .textCase(.uppercase)
                .foregroundStyle(Theme.muted)

            Text("\(result.total)")
                .font(.system(size: 72, weight: .heavy, design: .serif))
                .monospacedDigit()
                .foregroundStyle(Theme.gold)
                .shadow(color: Theme.gold.opacity(0.4), radius: 10)

            Text(result.notation)
                .font(.system(.callout, design: .monospaced))
                .foregroundStyle(Theme.muted)

            Text("Dice \(result.diceTotal)\(modifierSuffix)")
                .font(.footnote)
                .foregroundStyle(Theme.muted)

            LazyVGrid(columns: chipColumns, spacing: 10) {
                ForEach(result.rolls) { roll in
                    DieResultChip(roll: roll)
                }
            }
            .padding(.top, 4)
        }
        .frame(maxWidth: .infinity)
        .cardStyle()
    }

    private var modifierSuffix: String {
        if result.modifier > 0 { return " + \(result.modifier)" }
        if result.modifier < 0 { return " - \(-result.modifier)" }
        return ""
    }
}
