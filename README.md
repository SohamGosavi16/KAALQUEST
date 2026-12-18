<div align="center">

# KAALQUEST

**Discover History. Explore the World. Play Together.**

A global heritage exploration, educational gaming, and real-time multiplayer platform built with **Flutter** and **Serverpod 4.2.0**.

[![Flutter](https://img.shields.io/badge/Flutter-3.44%2B-087EFF?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.12%2B-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![Serverpod](https://img.shields.io/badge/Serverpod-4.2.0-14213D?style=for-the-badge&logo=dart&logoColor=white)](https://serverpod.dev)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16-0A192F?style=for-the-badge&logo=postgresql&logoColor=white)](https://www.postgresql.org)
[![Redis](https://img.shields.io/badge/Redis-6.2-0A192F?style=for-the-badge&logo=redis&logoColor=white)](https://redis.io)
[![MapLibre](https://img.shields.io/badge/MapLibre_GL-0.28.1-087EFF?style=for-the-badge&logo=mapbox&logoColor=white)](https://maplibre.org)

</div>

---

## Table of Contents

- [Features](#features)
- [Architecture & Flow Diagrams](#architecture--flow-diagrams)
- [Technology Stack](#technology-stack)
- [Project Structure](#project-structure)
- [Database Architecture](#database-architecture)
- [Installation & Local Development](#installation--local-development)
- [Development Challenges & How We Solved Them](#development-challenges--how-we-solved-them)
- [Troubleshooting Table](#troubleshooting-table)
- [Testing & Validation](#testing--validation)
- [Security](#security)
- [Cloud Deployment](#cloud-deployment)
- [Screenshots](#screenshots)
- [Documentation](#documentation)
- [Attribution & Licensing](#attribution--licensing)

---

## Features

- **Global Heritage Map**: Interactive **MapLibre GL** world map (`20°N, 0°E`) with zoom-aware spatial clustering, `#087EFF` teardrop pins, a compact **Default / Satellite** style switcher (OpenFreeMap dark vector + Esri World Imagery hybrid), country/category/search filtering, and a synchronized vertical heritage list.
- **Heritage Discovery & Enrichment**: Combines **1,323 active main sites** (`1,270` UNESCO World Heritage properties + `53` regional Indian/Maharashtra sites) and **5,607 component locations** across **215 countries**, enriched with Wikipedia, Wikidata SPARQL, Wikimedia Commons galleries, and Mapillary street-level imagery.
- **Global Quiz Challenges**: **7,728 active challenges** (multiple-choice, true/false, image identification, historical riddles, photo, and GPS geofence missions) with post-answer explanations, source attribution, auto-advance, and idempotent XP rewards.
- **Heritage GeoGuessr**: 5-round monument and map-pinning challenge across global UNESCO sites with country diversity, anti-repeat history, 60-second timer, full map gestures, and 1 km Haversine validation without leaking target coordinates before submission.
- **Real-Time Multiplayer Expeditions**: Room-code lobbies, destination suggestions and party voting, host itinerary ordering, live teammate GPS tracking, and Serverpod-streamed stages (`heritageIntro` → `heritageVideo` → `historicalDiscovery` → `teamQuiz` → `geoguessr` → `siteResults` → `nextSite` → `completed`).
- **Progression & Leaderboards**: Server-authoritative XP, level progression, automatic achievement unlocks, selectable explorer titles, expedition history, and global/weekly/party leaderboards.

---

## Architecture & Flow Diagrams

### 1. Complete Application Architecture

```mermaid
flowchart TB
    subgraph PL["Presentation Layer (aneshannnn_flutter)"]
        UI_AUTH["SignInScreen (Email + OTP)"]
        UI_SHELL["HomeShell (IndexedStack + Floating Capsule Dock)"]
        UI_EXP["ExploreScreen (MapLibre + Vertical List + Style Switcher)"]
        UI_DET["HeritageDetailScreen (Facts + Gallery + Street Imagery)"]
        UI_CHG["ChallengesScreen & ChallengeDetailScreen"]
        UI_GEO["StreetViewGameScreen (GeoGuessr)"]
        UI_MP["ExpeditionsScreen & ExpeditionRoomScreen"]
        UI_PROF["ProfileScreen (XP, Achievements, Titles, Leaderboards)"]
    end

    subgraph AL["Application & State Layer"]
        SVC["AnveshanService (Typed RPC + 15s Timeouts)"]
        LOC["LocationService (Geolocator / Web Fallback)"]
        STYLE["MapStyleLoader (Dark World JSON + Esri Satellite)"]
        MOTION["AnveshanMotion & AnveshanPageRoute"]
        SESS["FlutterAuthSessionManager & Serverpod Client"]
    end

    subgraph CL["Communication Layer (aneshannnn_client)"]
        RPC["Typed Serverpod RPC Endpoints"]
        STRM["Serverpod Stream (watchExpedition)"]
    end

    subgraph BL["Backend Layer (aneshannnn_server - Serverpod 4.2.0)"]
        EP_AUTH["EmailIdpEndpoint (Argon2id + JWT)"]
        EP_HER["HeritageEndpoint"]
        EP_CHG["ChallengeEndpoint"]
        EP_EXP["ExpeditionEndpoint"]
        EP_STR["StreetViewEndpoint"]
        EP_PLY["PlayerEndpoint"]
        PROG["ProgressionService & Geo/XP Utils"]
        SEED["Seeders & HeritageDeduplicationService"]
    end

    subgraph DL["Database & Cache Layer"]
        PG[("PostgreSQL 16")]
        RD[("Redis 6.2")]
    end

    subgraph EL["External Services"]
        OFM["OpenFreeMap"]
        ESRI["Esri World Imagery"]
        MAP["Mapillary Graph API v4"]
        WIKI["Wikipedia / Wikidata / Wikimedia"]
        SMTP["Gmail SMTP (STARTTLS 587)"]
        UNESCO["UNESCO whc001 Dataset"]
    end

    UI_AUTH --> SESS
    UI_SHELL --> UI_EXP & UI_CHG & UI_MP & UI_PROF
    UI_EXP --> UI_DET
    UI_CHG --> UI_GEO
    UI_EXP & UI_DET & UI_CHG & UI_GEO & UI_MP & UI_PROF --> SVC
    UI_EXP & UI_MP --> LOC
    UI_EXP & UI_GEO & UI_MP --> STYLE
    UI_SHELL --> MOTION
    SVC --> RPC
    SESS --> RPC
    UI_MP <--> STRM
    RPC --> EP_AUTH & EP_HER & EP_CHG & EP_EXP & EP_STR & EP_PLY
    STRM <--> EP_EXP
    EP_CHG & EP_EXP & EP_STR --> PROG
    EP_HER & EP_CHG & EP_EXP & EP_STR & EP_PLY --> PG
    EP_EXP <--> RD
    SEED --> PG & UNESCO
    EP_AUTH --> SMTP
    EP_HER & EP_STR --> MAP & WIKI
    UI_EXP & UI_GEO & UI_MP --> OFM & ESRI
```

### 2. Authentication & Registration

```mermaid
flowchart LR
    A["Launch KAALQUEST"] --> B{"Saved Session Valid?"}
    B -- Yes --> C["client.player.ensureMyProfile()"]
    B -- No --> D["SignInScreen: Register / Login / OTP"]
    D --> E["EmailIdpEndpoint (Argon2id + Gmail SMTP OTP)"]
    E -- "Invalid Code / Credentials" --> F["Display Auth Error & Retry"]
    F --> D
    E -- Verified --> G["JWT Session Issued"]
    G --> C
    C --> H{"UserProfile Exists?"}
    H -- No --> I["Idempotent Transaction: Create UserProfile + PlayerProgress"]
    H -- Yes --> J["Enter HomeShell"]
    I --> J
```

### 3. Heritage Discovery

```mermaid
flowchart LR
    A["Open Explore Tab"] --> B["MapStyleLoader + Foreground GPS Check"]
    B --> C["HeritageEndpoint.queryGlobalSites"]
    C -- Error / Timeout --> D["Error Banner + Retry"]
    D --> C
    C -- Success --> E["Sync Teardrop Pins & Clusters on MapLibre"]
    E --> F["Render Vertical Heritage List"]
    F --> G["Tap Pin or List Card"]
    G --> H["HeritageDetailScreen (Facts, Gallery, Mapillary)"]
```

### 4. Quiz & XP Progression

```mermaid
flowchart LR
    A["Select Country / Category / Site"] --> B["ChallengeEndpoint.getChallengesForSite"]
    B --> C["Render Question / Options / Image"]
    C --> D["ChallengeEndpoint.submitAnswer"]
    D --> E{"Server Answer Match?"}
    E -- "Yes (First Approval)" --> F["Award XP + Update Level & Rank"]
    E -- "Yes (Replay)" --> G["Record Approved (0 Duplicate XP)"]
    E -- No --> H["Record Rejected (0 XP)"]
    F --> I["ProgressionService Evaluates Achievements & Titles"]
    F & G & H --> J["Show Explanation + Attribution & Auto-Advance"]
```

### 5. GeoGuessr Gameplay

```mermaid
flowchart LR
    A["Start 5-Round GeoGuessr"] --> B["StreetViewEndpoint.startGame (Global Country-Diverse Pool)"]
    B --> C["Resolve Mapillary Street Photo or Verified UNESCO Photo"]
    C --> D["Return StreetViewRoundView (Target Coordinates Hidden)"]
    D --> E["Player Picks Monument & Pins Guess on MapLibre"]
    E --> F["submitGuess -> Server Haversine Distance & 1 km Check"]
    F --> G["Reveal Actual Coordinates, Distance, Score & Award XP"]
```

### 6. Multiplayer Expedition Lifecycle

```mermaid
stateDiagram-v2
    [*] --> lobby: createExpedition / joinExpedition
    lobby --> heritageIntro: Host startExpedition
    heritageIntro --> heritageVideo: advanceStage
    heritageVideo --> historicalDiscovery: advanceStage
    historicalDiscovery --> teamQuiz: advanceStage
    teamQuiz --> teamQuiz: Next synchronized question
    teamQuiz --> geoguessr: All quiz rounds completed
    geoguessr --> siteResults: advanceStage
    siteResults --> nextSite: advanceStage
    nextSite --> heritageIntro: Next site in itinerary
    nextSite --> completed: Final site completed
    completed --> [*]
```

### 7. Database Relationships

```mermaid
erDiagram
    UserProfile ||--|| PlayerProgress : has
    UserProfile ||--o{ ChallengeSubmission : submits
    UserProfile ||--o{ Expedition : hosts
    UserProfile ||--o{ ExpeditionMember : joins
    UserProfile ||--o{ StreetViewGame : plays
    HeritageSite ||--o| HeritageEnrichment : enriches
    HeritageSite ||--o{ HistoricalFact : documents
    HeritageSite ||--o{ Challenge : contains
    HeritageSite ||--o{ MysteryLocation : maps_to
    Challenge ||--o{ ChallengeSubmission : receives
    Expedition ||--|| ExpeditionState : tracks
    Expedition ||--o{ ExpeditionMember : includes
    Expedition ||--o{ ExpeditionDestination : itineraries
    Expedition ||--o{ ExpeditionGeoGuess : records
    StreetViewGame ||--o{ StreetViewRound : contains
    StreetViewRound ||--o{ StreetViewGuess : evaluates
```

---

## Technology Stack

| Category | Technology | Verified Version / Details |
|---|---|---|
| **Mobile & Web UI** | Flutter / Dart | Flutter `^3.44.4`, Dart `^3.12.2` |
| **Backend Framework** | Serverpod | `4.2.0` (`serverpod`, `serverpod_cloud_storage`) |
| **Authentication** | Serverpod Auth IDP | `4.2.0` (Email OTP, Argon2id, JWT refresh tokens) |
| **Database** | PostgreSQL | `ghcr.io/serverpod/postgres:16` |
| **Cache & Streams** | Redis | `redis:6.2.6` (`watchExpedition` pub/sub) |
| **Map Rendering** | MapLibre GL | `maplibre_gl: ^0.28.1` (`flutter_map: ^8.4.0` fallback) |
| **Map Styles & Tiles** | OpenFreeMap & Esri | OpenFreeMap dark vector + Esri World Imagery raster |
| **Location Services** | Geolocator | `geolocator: ^14.0.1` (conditional Web fallback) |
| **Email & Media APIs** | Gmail SMTP & Open APIs | Gmail STARTTLS `587`, Mapillary v4, Wikipedia, Wikidata, Commons |
| **Containers & Testing** | Docker & Dart/Flutter Test | Docker Compose, `serverpod_test: 4.2.0`, `flutter_test` |

---

## Project Structure

```text
.
├── aneshannnn_flutter/          # KAALQUEST Flutter app
│   ├── assets/map_styles/       # Bundled dark world MapLibre Style JSON
│   ├── lib/screens/             # Explore, Challenges, GeoGuessr, Expeditions, Profile, SignIn
│   ├── lib/services/            # AnveshanService, conditional LocationService
│   ├── lib/widgets/             # Map overlays, Expedition stages, StreetViewPanorama, Transitions
│   └── test/                    # 27 Flutter widget & navigation tests
├── aneshannnn_client/           # Auto-generated Serverpod client & protocol
├── aneshannnn_server/           # Serverpod 4.2.0 backend
│   ├── assets/data/             # Official UNESCO whc001 dataset
│   ├── config/                  # development.yaml, production.yaml, passwords.yaml (gitignored)
│   ├── lib/src/endpoints/       # heritage, challenge, expedition, street_view, player endpoints
│   ├── lib/src/models/          # .spy.yaml database & DTO models
│   ├── lib/src/services/        # Seeders, Deduplication, Progression, Mapillary, Wiki, SMTP
│   ├── migrations/              # Additive PostgreSQL migrations
│   └── test/                    # 49 unit & integration tests
└── docs/                        # Detailed architecture, DB, API, dev, security, deploy, troubleshooting docs
```

---

## Database Architecture

KAALQUEST defines 16 PostgreSQL tables in `.spy.yaml` models (`user_profiles`, `player_progress`, `heritage_sites`, `heritage_enrichments`, `historical_facts`, `challenges`, `challenge_submissions`, `expeditions`, `expedition_members`, `expedition_destinations`, `expedition_states`, `expedition_geo_guesses`, `mystery_locations`, `street_view_games`, `street_view_rounds`, `street_view_guesses`). Startup seeders import the official UNESCO `whc001` dataset idempotently alongside regional Indian/Maharashtra sites and reconcile overlapping entries via `HeritageDeduplicationService`. See [docs/DATABASE.md](docs/DATABASE.md).

---

## Installation & Local Development

```powershell
# 1. Start PostgreSQL 16 and Redis 6.2
cd D:\aneshannnn\aneshannnn_server
docker compose up -d

# 2. Install server dependencies, generate protocol, apply migrations, and start backend
dart pub get
serverpod generate
dart run bin/main.dart --apply-migrations --role=maintenance
dart run bin/main.dart

# 3. Run KAALQUEST Flutter app (new terminal)
cd D:\aneshannnn\aneshannnn_flutter
flutter pub get
flutter run
# For physical Android device on same Wi-Fi:
flutter run --dart-define=SERVER_URL=http://<HOST_LAN_IP>:8080/
```

See [docs/DEVELOPMENT.md](docs/DEVELOPMENT.md) for full prerequisites, secret setup (`config/passwords.yaml`), and emulator/device networking.

---

# Development Challenges & How We Solved Them

Building KAALQUEST across Flutter, MapLibre GL, Serverpod 4.2.0, and Windows surfaced real engineering challenges:

- **MapLibre Black Map & Flickering**: Passing `'assets/map_styles/anveshan_dark_world.json'` directly to `MapLibreMap` caused `E/Mbgl {ParseStyle}: Failed to parse style: Invalid value. at offset 0`. Soft-keyboard animations also resized the root `Scaffold` and recreated the PlatformView. Fixed via `MapStyleLoader` (`rootBundle.loadString` + OpenFreeMap HTTPS fallback), `resizeToAvoidBottomInset: false` in `HomeShell`, `_KeyboardInsetPad`, and keyed `_ExploreMapSurface` isolation.
- **GeoGuessr Global Pool & Attribution Overflow**: Initial GeoGuessr rounds picked only from 26 India-seeded `mystery_locations`, and long UNESCO/Wikimedia credits overflowed `StatusBadge`. Fixed `StreetViewEndpoint.startGame` to sample country-diversely across `214` countries (`externalImageUrl` + Mapillary), wrapped `StatusBadge` text in `Flexible`, and moved attribution into a bounded 2-line pill.
- **Quiz Progression & Duplicate Heritage Records**: Fixed `ChallengeDetailScreen` auto-advance, `ChallengesScreen.didUpdateWidget` dropdown sync, and added `HeritageDeduplicationService` to merge `qutub-minar` with `unescoId: 233` (`Qutb Minar and its Monuments, Delhi`) while preserving all Indian/Maharashtra quizzes.
- **Profile & Heritage Loading Resilience**: Added concurrency-safe `ensureMyProfile`, `15s` request timeouts in `AnveshanService`, and `_loadingInFlight` / `_sitesLoadSeq` request guards.
- **Serverpod Build-Hook Cache Error**: Cleared corrupted `.dart_tool/hooks_runner` cache files causing `DependenciesHashFile._readFile` `FormatException: Unexpected character (at character 1)`.

Full technical details are documented in [docs/TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md).

---

## Troubleshooting Table

| Problem | Likely cause | Resolution | Status |
|---|---|---|---|
| Black/blank Explore map (`Invalid value. at offset 0`) | Bare asset path passed to MapLibre `Style.Builder` | Load JSON via `MapStyleLoader` + OpenFreeMap fallback | Resolved |
| Map flickers when keyboard opens | Root `Scaffold` resizing MapLibre PlatformView | `resizeToAvoidBottomInset: false` + `_KeyboardInsetPad` | Resolved |
| RenderFlex overflow on small screens / attribution | Unbounded `Row`/`Text` in `StatusBadge` & dropdowns | `Flexible`, `isExpanded: true`, 2-line attribution pill | Resolved |
| GeoGuessr showed only Indian sites | Only 26 Indian `mystery_locations` had `imageUrl` | Global country-diverse selection using verified UNESCO/Mapillary imagery | Resolved |
| Mapillary street-level imagery unavailable | No Mapillary coverage at remote monuments | Honest UNESCO/Wikimedia photo fallback (never labeled street view) | Environment-dependent |
| Duplicate Qutub Minar & missing Indian site quizzes | Overlapping seeder slugs & dropdown `didUpdateWidget` | `HeritageDeduplicationService` + keyed dropdown & endpoint fix | Resolved |
| Profile / Heritage Sites stuck loading | Stopped local backend, `10.0.2.2` on physical phone, or concurrent init | `15s` timeouts, request guards, idempotent `ensureMyProfile` | Partially resolved |
| Physical two-device multiplayer verification | Tested in automated 2-player Serverpod suite | Automated sync/reconnect tests pass; live 2-phone test pending | Partially resolved |
| `flutter pub add geolocator` TLS / Web unsupported | Registry TLS failure & Web lacks native GPS | Conditional `LocationService` (`io` vs Web `unsupported`) | Resolved |
| `DependenciesHashFile._readFile` `FormatException` | Corrupted `.dart_tool/hooks_runner` cache file | Stopped server and removed malformed hook cache file | Resolved |
| Intermittent Windows BSOD during dev | Host network filter driver instability | Host driver debugging outside app scope | Environment-dependent |
| GitHub push rejected (`GH007`) / remote not found | Personal email in commit author or wrong remote URL | Use GitHub noreply email & verify `git remote -v` | Environment-dependent |
| README Markdown rendering as raw text | Escaped headings or unclosed Mermaid fences | Unescaped ATX headings & balanced `mermaid` fences | Resolved |

---

## Testing & Validation

- **Server (`aneshannnn_server`)**: `dart analyze` (`No issues found!`) and `dart test` → **49/49 passed** (authentication, Argon2id, Gmail SMTP templates, global UNESCO seeding, deduplication, Indian/Maharashtra/global quizzes, 2-player multiplayer expeditions, GeoGuessr Haversine & coordinate-hiding).
- **Client (`aneshannnn_client`)**: `dart analyze` → `No issues found!`.
- **Flutter (`aneshannnn_flutter`)**: `flutter analyze` (`No issues found!`) and `flutter test` → **27/27 passed** (map markers, style switcher, overflow checks, GeoGuessr attribution, iOS-inspired navigation transitions).
- **Android Build**: `flutter build apk --debug` and `flutter build apk --release` both compiled cleanly.
- **Physical Device**: Redmi Note 14 5G (`CYZXDUSCUKLV9H79`) verified APK install and clean launch (`0` `Mbgl:E` style errors); full interactive multi-account and two-phone walk-through remains manual.

---

## Security

All credentials (`database`, `redis`, `serviceSecret`, `emailSecretHashPepper`, `jwtHmacSha512PrivateKey`, `jwtRefreshTokenHashPepper`, `gmailSmtpUsername`, `gmailSmtpAppPassword`, `mapillaryAccessToken`) are isolated in gitignored `aneshannnn_server/config/passwords.yaml` or Serverpod Cloud secret storage. Passwords use native Argon2id, quiz answers and GeoGuessr target coordinates are stripped until server validation, and root `.gitignore` blocks `.env*`, keystores, and credentials. See [docs/SECURITY.md](docs/SECURITY.md).

---

## Cloud Deployment

- **Local Backend**: Operational (`Serverpod 4.2.0` + Docker PostgreSQL/Redis)
- **GitHub Repository**: Local Git initialized (`main` branch, awaiting initial commit/push approval)
- **Serverpod Cloud CLI**: Installed (`4.2.0`)
- **Cloud Auth, Project Launch, Secrets & Deploy**: Pending interactive `serverpod cloud auth login` → `serverpod cloud launch` → `serverpod cloud password set` → `serverpod cloud deploy`. See [docs/DEPLOYMENT.md](docs/DEPLOYMENT.md).

---

## Screenshots

> Add real device captures here after your final physical-device walk-through:
> - `[Explore Map — Default & Satellite]` (`docs/screenshots/explore_map.png` — placeholder)
> - `[Heritage Detail & Wikimedia Gallery]` (`docs/screenshots/heritage_detail.png` — placeholder)
> - `[Challenges & Explanations]` (`docs/screenshots/challenges.png` — placeholder)
> - `[Global GeoGuessr]` (`docs/screenshots/geoguessr.png` — placeholder)
> - `[Multiplayer Expedition Room]` (`docs/screenshots/multiplayer_expedition.png` — placeholder)
> - `[Explorer Profile & Leaderboards]` (`docs/screenshots/profile.png` — placeholder)

---

## Documentation

- [System Architecture](docs/ARCHITECTURE.md)
- [Database Schema & Seeders](docs/DATABASE.md)
- [Backend API Reference](docs/API.md)
- [Local Development Guide](docs/DEVELOPMENT.md)
- [Development Challenges & Troubleshooting](docs/TROUBLESHOOTING.md)
- [Security Architecture](docs/SECURITY.md)
- [Serverpod Cloud Deployment](docs/DEPLOYMENT.md)

---

## Attribution & Licensing

- **UNESCO World Heritage Centre**: Official World Heritage List (`whc001`, [data.unesco.org](https://data.unesco.org/explore/assets/whc001/)), licensed under **CC BY-SA 4.0**.
- **Maps, Satellite & Media**: **OpenFreeMap** / **OpenStreetMap** contributors, **Esri, Maxar, Earthstar Geographics**, **Mapillary**, and **Wikimedia Commons / Wikipedia** contributors.
