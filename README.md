# iTunesSwiftUI

A SwiftUI app for searching movies, podcasts, music, and more via the [iTunes Search API](https://developer.apple.com/library/archive/documentation/AudioVideo/Conceptual/iTuneSearchAPI/).

---

## Requirements

| Tool  | Version |
|-------|---------|
| Xcode | 26.2+   |
| Swift | 5.0+    |
| iOS   | 26.2+   |

No third-party dependencies — no package manager setup required.

---

## Getting Started

1. **Clone the repo**
   ```bash
   git clone <repo-url>
   cd iTunesSwiftUI
   ```

2. **Open the project**
   ```bash
   open iTunesSwiftUI.xcodeproj
   ```

3. **Select a simulator or device** in Xcode's scheme toolbar, then press `⌘R` to build and run.

---

## Architecture

| Layer        | Pattern                          |
|--------------|----------------------------------|
| UI           | SwiftUI                          |
| State        | `@Observable` MVVM               |
| Navigation   | Coordinator + Router (per-feature) |
| DI           | Protocol-based constructor injection via Factories |
| Concurrency  | `async/await`                    |
| Networking   | `URLSession` via `APIClient`     |

### Folder Structure

```
iTunesSwiftUI/
├── API/                  # APIClient + protocol
├── Components/           # Shared reusable views (SafariView, etc.)
├── Coordinators/         # App, Auth, Dashboard, Search, Favorites
├── Factories/            # AppFactory + per-feature factories & protocols
├── Features/
│   ├── Login/
│   ├── Search/
│   │   └── StateViews/   # Idle, Loading, Success, Error states
│   ├── Favorites/
│   └── TrackDetails/
├── Mock/                 # Preview/test stubs
├── Models/               # Decodable domain models (Track, SearchQuery, …)
├── Modifiers/            # Custom SwiftUI view modifiers
├── Router/               # AppRoute, Router protocol, per-feature routers
└── Services/
    ├── Search/
    └── Session/
```

---

## API

- **Base URL:** `https://itunes.apple.com/search`
- **Auth:** None
- No API key or `.env` setup needed — the app works out of the box.

---

## Login

Authentication is mocked. Enter any non-empty email and password to log in.
