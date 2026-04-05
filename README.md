# CalendarWidget

An iOS Calendar Widget app built with SwiftUI and WidgetKit that displays monthly calendar events on your home screen.

## Features

- 📅 Monthly calendar view with event indicators
- 🔔 EventKit integration for reading calendar events
- 🎨 Customizable widget appearance
- ⚡ Interactive widget with month navigation (iOS 17+)
- 🔒 Calendar permission handling

## Requirements

- Xcode 15+
- iOS 17.0+
- Swift 5.9+
- macOS (for development)

## Project Structure

```
CalendarWidget/
├── CalendarWidget/               # Main app target
│   ├── Views/
│   │   └── Components/
│   └── ViewModels/
├── CalendarWidgetExtension/      # WidgetKit extension target
│   ├── Views/
│   ├── Provider/
│   └── Intents/
└── Shared/                       # Shared code between targets
    ├── Models/
    ├── Services/
    ├── Extensions/
    └── DesignSystem/
```

## Setup

Follow the instructions in [SETUP.md](SETUP.md) to configure the Xcode project on your Mac.

## Branches

| Branch    | Purpose                                      |
|-----------|----------------------------------------------|
| `main`    | Stable production-ready code                 |
| `release` | Release candidates and version preparation   |
| `develop` | Active development and feature integration   |

## Architecture

- **MVVM** pattern with SwiftUI
- **EventKit** for calendar data access
- **WidgetKit** for home screen widgets
- **App Groups** for shared data between app and extension
- **AppIntents** for interactive widget actions

## License

MIT License — see [LICENSE](LICENSE) for details.
