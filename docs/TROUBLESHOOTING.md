# KAALQUEST Development Challenges & Troubleshooting

This document records the real engineering problems encountered while building KAALQUEST, their root causes, implemented fixes, and current status.

---

## A. Map Rendering & MapLibre Issues
- **Black/Blank Map (`E/Mbgl {ParseStyle}: Failed to parse style: Invalid value. at offset 0`)**:
  - *Cause*: Passing the bare relative asset string `'assets/map_styles/anveshan_dark_world.json'` directly to `MapLibreMap(styleString: ...)` caused Android MapLibre's `Style.Builder` to attempt JSON parsing on the path string. `anveshan_dark_world.json` also referenced `wood-pattern` without guaranteeing sprite availability.
  - *Fix*: Created `MapStyleLoader` (`lib/utils/map_style_loader.dart`) to load and cache the bundled Style JSON string via `rootBundle.loadString(...)` with `https://tiles.openfreemap.org/styles/dark` fallback, added an Esri World Imagery + OpenFreeMap labels Satellite hybrid style, and added an 8-second style fallback timer.
  - *Status*: **Resolved** (verified `0` `Mbgl:E` parse errors on Redmi Note 14 5G launch and `27/27` Flutter tests).
- **Map Flickering & Keyboard Viewport Resizing**:
  - *Cause*: Opening the soft keyboard resized the root `Scaffold`, changing `MapLibreMap` PlatformView dimensions and triggering repeated `FlutterJNI` viewport metrics updates.
  - *Fix*: Set `resizeToAvoidBottomInset: false` in `HomeShell`, applied `_KeyboardInsetPad` locally to non-map tabs, isolated `_ExploreMapSurface` with a `GlobalKey` inside `IndexedStack`, used `ValueNotifier<_ExploreUiState>`, and batched/signature-gated symbol updates.
  - *Status*: **Resolved**.

## B. Flutter UI Overflow & Performance
- **RenderFlex Overflows & Dropdown Width**:
  - *Cause*: Narrow mobile screens (`360x640`) overflowed unconstrained rows, long heritage titles, and `DropdownButtonFormField` items without `isExpanded: true`.
  - *Fix*: Added `isExpanded: true`, `Expanded` / `Flexible`, `Wrap`, `cacheWidth` / `cacheHeight` on thumbnails, and lazy tab mounting in `HomeShell`.
  - *Status*: **Resolved** (`phase18a_overflow_test.dart`, `navigation_animations_test.dart`).

## C. GeoGuessr & Street-Level Imagery
- **India-Only Pool**:
  - *Cause*: Only 26 `mystery_locations` (all in India) had `imageUrl` populated, and `StreetViewEndpoint.startGame` prioritized `withImagery` first.
  - *Fix*: Expanded `startGame` to select from the global pool of active sites with verified `externalImageUrl` (`214` countries) or `imageUrl`, enforcing country diversity and excluding the player's last 3 games.
  - *Status*: **Resolved** (automated multi-country tests pass).
- **Street-Level Imagery Coverage & Attribution Overflow**:
  - *Cause*: Mapillary has no street-level coverage for many remote UNESCO monuments; long attribution strings overflowed `StatusBadge` horizontally.
  - *Fix*: Added honest `UNESCO World Heritage Photograph` / `Wikimedia Commons Photograph (Not a 360° panorama)` fallback labels, refreshed stale Mapillary CDN URLs (`>= 12h`), wrapped `StatusBadge` text in `Flexible`, and moved GeoGuessr attribution into a bounded 2-line container (`street_view_panorama.dart`).
  - *Status*: **Resolved** for UI/fallback/scoring; external Mapillary coverage remains **Environment-dependent**.
- **Answer-Map Gestures & Target Security**:
  - *Fix*: Enabled scroll, pinch zoom, double-tap zoom, rotate, tilt, tap-to-pin, and `draggable: true` (`onFeatureDrag`) with `EagerGestureRecognizer`. `StreetViewRoundView` strips target coordinates until `submitGuess`.
  - *Status*: **Resolved**.

## D. Multiplayer Expeditions
- **Synchronization, Reconnect & GeoGuessr Accuracy**:
  - *Fix*: Implemented server-authoritative `ExpeditionState` (`ExpeditionStage` state machine), `watchExpedition` streams over Serverpod pub/sub + Redis, reconnect recovery via `getExpeditionDetails`, independent per-player quiz/GeoGuessr records, and 1 km Haversine validation.
  - *Status*: **Resolved** in automated 2-player integration tests; simultaneous physical two-device testing is **Partially resolved** (pending manual two-phone test).

## E. Quiz & Heritage Data Integrity
- **Quiz Progression, Missing Indian Quizzes & Duplicates**:
  - *Fix*: Fixed `ChallengeDetailScreen` auto-advance, fixed `ChallengesScreen.didUpdateWidget` + `ValueKey` dropdown updates, included the 4 Indian serial component sites in `getSitesForChallenges`, and created `HeritageDeduplicationService` to merge `qutub-minar` with `unescoId: 233` (`Qutb Minar and its Monuments, Delhi`) and link serial components without deleting data.
  - *Status*: **Resolved** (`49/49` server tests, `0` Indian sites with zero challenges).

## F. Profile & Heritage Loading
- **Loading / Reachability & Concurrency**:
  - *Cause*: Unstarted Serverpod daemon or emulator-only `10.0.2.2:8080` on a physical device, missing client request timeouts, missing `_sitesLoadSeq` / `_loadingInFlight` guards, and concurrent first-login `ensureMyProfile` race.
  - *Fix*: Made `ensureMyProfile` concurrency-safe, added `15s` request timeouts in `AnveshanService`, added request guards in `ExploreScreen` and `ProfileScreen`, and verified live `HTTP 200` responses on `localhost:8080` and LAN IP.
  - *Status*: **Partially resolved** (backend, automated tests, and LAN `HTTP 200` verified; final multi-account interactive Redmi Note 14 5G walk-through pending manual confirmation).

## G. Flutter Geolocator & Build Issues
- **pub.dev TLS Failure & Web Unsupported Platform**:
  - *Fix*: Resolved dependency installation and separated `LocationService` via conditional imports (`location_service_io.dart` for Android foreground `Geolocator` vs `location_service_web.dart` returning `LocationAccessStatus.unsupported`).
  - *Status*: **Resolved** (Web fallback + Android build verified; physical GPS permissions depend on device settings).

## H. Serverpod Build-Hook Cache Error
- **Error**: `DependenciesHashFile._readFile` → `FormatException: Unexpected character (at character 1)` in `.dart_tool/hooks_runner`.
- *Fix*: Stopped running server process and cleared the malformed hooks_runner cache file without touching source or Pub cache.
- *Status*: **Resolved** (subsequent `dart test` runs compile native hooks cleanly).

## I. Windows Development Environment Stability
- *Issue*: Intermittent Windows BSOD crashes during local development involving network filter drivers while running long-lived local server/network tooling.
- *Status*: **Environment-dependent** (host OS/driver issue outside KAALQUEST application code).

## J. GitHub Publishing & Email Privacy
- *Issue*: Incorrect remote repository URL (`Repository not found`) or GitHub `GH007` private email push protection when using a personal email in commit author metadata.
- *Fix*: Initialize from `D:\aneshannnn`, configure Git user email to your GitHub `<id>+<user>@users.noreply.github.com` address before committing, and verify `git remote -v` before pushing.
- *Status*: **Environment-dependent** (local Git repo initialized at `D:\aneshannnn`; initial commit/push awaiting user approval).

## K. README Markdown Rendering
- *Issue*: Escaped headings, broken badge syntax, or unclosed Mermaid fences causing raw text or single-line rendering on GitHub.
- *Fix*: Use unescaped ATX headings (`#`, `##`), properly closed `mermaid` blocks, quoted node labels containing parentheses, and verify fence counts before committing.
- *Status*: **Resolved**.
