# DiceRoller

A D&D dice roller for Swift Playgrounds (iPad or Mac), inspired by the layout of a typical tabletop dice roller. The styling is original.

## Open and run

1. Open `DiceRoller.swiftpm` in Swift Playgrounds (iPad or Mac, Swift Playgrounds 4 or later).
2. Tap **Run**.

## Features

- Tap d4, d6, d8, d10, d12, d20 or d100 to add a die to your roll.
- Tap a chip in "Your roll" to take one die back out.
- Set a modifier between -20 and +20 with the stepper.
- **Roll** shows the total, the dice total, and each die. Natural 20s are gold and natural 1s are red on the d20.
- **Clear** resets the dice, modifier and current result.
- The last 10 rolls appear under "Recent rolls".

## Layout

| File | Purpose |
| --- | --- |
| `DiceRollerApp.swift` | App entry point |
| `ContentView.swift` | Main screen and result view |
| `Components.swift` | Die tiles, pool chips, and result chips |
| `DiceTray.swift` | Roll state: pool, modifier, history |
| `Models.swift` | `DieType`, `DieRoll`, `RollResult` |
| `Package.swift` | Swift Playgrounds app manifest |
