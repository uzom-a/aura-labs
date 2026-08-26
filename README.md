# AuraLabs

AuraLabs is a private, passcode-protected mood journal for iOS, built with SwiftUI.

Every day you check in with an emoji and an optional journal entry. Over time, AuraLabs turns those check-ins into a simple picture of your emotional patterns — so you can notice trends and be a little kinder to yourself about them.

## Features

- **Passcode lock** — the journal opens only after the correct passcode is entered, keeping entries private.
- **Emoji check-ins** — log how you're feeling with a quick emoji pick, plus a free-text journal entry.
- **Mood chart** — a donut chart breaks down your check-ins by feeling, so patterns are visible at a glance.
- **Gentle nudges** — when one feeling shows up often, AuraLabs surfaces a short, supportive message rather than staying silent about it.
- **Journal calendar** — a monthly calendar view marks the days you checked in, making consistency easy to track.

## Project structure

```
AuraLabs/
├── AuraLabsApp.swift            # App entry point
├── ContentView.swift            # Root view: state + top-level layout
├── ContentView+Passcode.swift   # Passcode lock screen
├── ContentView+Journal.swift    # Emoji picker + journal entry + save logic
├── ContentView+MoodChart.swift  # Mood chart section + supportive messaging
├── ContentView+Calendar.swift   # Calendar section
├── EmojiPieChartView.swift      # Donut chart + segment shape
├── EmojiKeyView.swift           # Chart legend
└── CalendarView.swift           # Monthly calendar grid
```

## Getting started

1. Open the `AuraLabs` folder in Xcode (or create a new SwiftUI App project and add these files).
2. Build and run on iOS 17+ (uses `NavigationStack` and `LazyVGrid`).
3. Default passcode for development is `1234` — change `correctPasscode` in `ContentView.swift` before shipping.

## Status

Early prototype. Entries currently live only in memory for the session — persistence (e.g. Core Data / SwiftData) is planned next.
