# Phase 9 — Technology Selection: Mealiva

**Application Name:** Mealiva  
**Platform:** Cross-Platform Mobile & Web (`Common-Template/Source-Code/`)  
**Phase:** Phase 9 — Technology Selection  
**Builds On:** [PHASE_1_PROJECT_PLANNING.md](PHASE_1_PROJECT_PLANNING.md) through [PHASE_8_PROTOTYPE.md](PHASE_8_PROTOTYPE.md)

---

## 1. Selection Criteria

To fulfill Mealiva's requirements (Phases 1–8) and the `Common-Template` repository contract, technologies are chosen based on:
1. **Cross-Platform Delivery:** Single codebase producing Android release builds (`.apk` / `.aab`) and Chrome Web previews.
2. **Offline-First Reliability:** Full functionality (Auth session, Meal Posting, Discovery, Requests, Planner) without requiring internet connectivity.
3. **Material 3 UI Fidelity:** Native support for Light/Dark themes, adaptive navigation bars, chips, and accessible widgets.
4. **Maintainability & Testing:** Built-in static analysis, fast unit/widget tests, and clean repository abstractions for future cloud sync.

---

## 2. Selected Technology Stack

| Layer | Selected Technology | Purpose in Mealiva | Why Chosen |
|---|---|---|---|
| **Frontend Framework** | **Flutter (Material 3)** | Cross-platform UI for Android & Chrome Web (`Source-Code/`) | Matches project template, 60 fps rendering, built-in Material 3 theming (`useMaterial3: true`) |
| **Programming Language** | **Dart (Sound Null Safety)** | Models, services, state logic, and UI widgets | Strong typing prevents null bugs in portion counts, dates, and request state transitions |
| **State Management** | **Flutter `ChangeNotifier` / `Provider`** | Reactive state across Discover, Share, Requests, Planner, and Profile | Lightweight, readable, minimal boilerplate, and simple to unit test |
| **Local Storage (Structured)** | **`sqflite` (Android) / `shared_preferences` (JSON)** | Persist `UserProfile`, `MealListing`, `MealRequest`, `Recipe`, `MealPlanEntry`, and `GroceryItem` | Reliable offline persistence across app restarts without backend setup |
| **Session & Preferences** | **`shared_preferences` + `crypto`** | Persist active user session, theme mode, and hashed local credentials | Fast key-value reads on startup; clean password hashing (`SHA-256`) |
| **Cloud Upgrade Path (Optional v2)** | **Firebase (`Auth`, `Firestore`, `FCM`)** | Multi-device real-time meal sync & push notifications | Abstracted behind repository interfaces so v1.0 stays offline-first and easily extensible |
| **Testing & Linting** | **`flutter_test` + `flutter_lints`** | Unit tests (portion math, request state transitions) & widget tests | Enforces `flutter analyze` zero-error quality gates per milestone |
| **Build & Packaging** | **Flutter CLI + Android SDK / Gradle** | `flutter build apk --release`, `flutter build appbundle --release`, `flutter run -d chrome` | Produces store-ready `.apk`/`.aab` in `Common-Template/apk/` |
| **Version Control & Tracking** | **Git + GitHub + Changelog Agent** | Primary commits + `docs(changelog)` progression tracking (`CHANGELOG.md`) | Auditable milestone history synced to `origin/main` |

---

## 3. Architecture & Technology Rationale

### Why Flutter + Dart?
- Delivers consistent Material 3 Light and Dark UI from one codebase on both Android phones (Food Donors/Receivers on the move) and Chrome Web (quick previewing).
- Directly matches the `Common-Template/Source-Code/` contract (`flutter analyze`, `flutter test`, `flutter build apk --release`).

### Why Repository Abstraction + Offline-First Storage?
- In v1.0, users can register, sign in, post meals, filter dishes, manage requests, and organize weekly plans immediately with zero external API keys or cloud downtime.
- Defining clean abstract interfaces (`AuthRepository`, `MealRepository`, `RequestRepository`, `PlannerRepository`) allows swapping local storage for Firebase/REST APIs in future versions without rewriting UI screens.

### Why `ChangeNotifier` / `Provider`?
- Mealiva's state transitions (e.g., accepting a request -> decrementing `remainingPortions` -> marking a listing `Claimed` -> unlocking pickup instructions) map cleanly to service-backed `ChangeNotifier` controllers with deterministic widget rebuilds.

---

## 4. Planned `pubspec.yaml` Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.2
  shared_preferences: ^2.3.2
  crypto: ^3.0.3
  intl: ^0.19.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^5.0.0
```

*(Dependencies stay minimal, cross-platform across Android and Web, and require no native API keys.)*

---

## 5. Next Phase Handoff (Phase 10)

Phase 10 (**Development Environment Setup**) will document and verify installing and configuring the required tools (Flutter SDK, Dart, Android SDK/Command-line tools, Chrome, Git, and VS Code extensions) so `Common-Template/Source-Code/` can be scaffolded and built cleanly.
