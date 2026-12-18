<div align="center">

# KAALQUEST

**Global Heritage Exploration, Interactive Storytelling, GeoGuessr & Real-Time Multiplayer Expeditions**

[![Flutter](https://img.shields.io/badge/Flutter-3.44%2B-087EFF?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.12%2B-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![Serverpod](https://img.shields.io/badge/Serverpod-4.2.0-14213D?style=for-the-badge&logo=dart&logoColor=white)](https://serverpod.dev)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16-0A192F?style=for-the-badge&logo=postgresql&logoColor=white)](https://www.postgresql.org)
[![Redis](https://img.shields.io/badge/Redis-6.2-0A192F?style=for-the-badge&logo=redis&logoColor=white)](https://redis.io)
[![MapLibre](https://img.shields.io/badge/MapLibre_GL-0.28.1-087EFF?style=for-the-badge&logo=mapbox&logoColor=white)](https://maplibre.org)

</div>

---

## Overview

**KAALQUEST** is a full-stack heritage exploration, educational gaming, and real-time multiplayer platform built with **Flutter** and **Serverpod 4.2.0**. Players explore **6,930+ active heritage records** across **215 countries**—combining the official UNESCO World Heritage Centre dataset (`whc001`) with regional Indian and Maharashtra heritage sites—on an interactive **MapLibre** world map with **Default** (OpenFreeMap dark vector) and **Satellite** (Esri World Imagery + OpenFreeMap labels) styles.

Every site connects to server-authoritative **Challenges & Quizzes**, a **5-round Heritage GeoGuessr** mode powered by **Mapillary Graph API v4** and verified UNESCO/Wikimedia photography, and **synchronized Multiplayer Expeditions** streamed over Serverpod real-time channels.

---

## Key Features

- **Interactive Global Heritage Map**: MapLibre GL world map (`20°N, 0°E`) with zoom-aware spatial clustering, Google Maps-inspired `#087EFF` teardrop pins, a compact **Default / Satellite** style switcher, country/category/search filtering, and a synchronized vertical heritage list.
- **Rich Heritage Discovery**: On-demand enrichment from **Wikipedia**, **Wikidata SPARQL**, **Wikimedia Commons**, and **Mapillary**, persisted in PostgreSQL with full source attribution (`CC BY-SA 4.0`).
- **Site-Specific Challenges & Quizzes**: **7,728 active challenges** (multiple-choice, true/false, image identification, historical riddles, photo, and GPS geofence missions) with post-answer educational explanations, auto-advance, server-authoritative validation, and idempotent XP awards.
- **Global Heritage GeoGuessr**: 5-round monument and coordinate guessing game spanning global UNESCO properties with country diversity, anti-repeat filtering, a 60-second countdown, 1 km Haversine accuracy scoring, and full gesture support (pan, pinch-zoom, double-tap, rotate, tilt, tap/drag pin). Target coordinates are never exposed prior to submission.
- **Real-Time Multiplayer Expeditions**: Room-code lobbies, destination suggestions and party voting, host itinerary ordering, live teammate GPS positions, synchronized stage progression (`heritageIntro` → `heritageVideo` → `historicalDiscovery` → `teamQuiz` → `geoguessr` → `siteResults` → `nextSite` → `completed`), and reconnect state recovery.
- **Gamification & Progression**: Server-authoritative XP, level progression, automatic achievement unlocks, selectable explorer titles, expedition history, and global/weekly/party leaderboards.
- **Production Security**: Serverpod `emailIdp` with Argon2id password hashing, JWT refresh tokens, real Gmail STARTTLS OTP delivery, and server-side secret isolation.

---

## System Architecture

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
        SVC["AnveshanService (Timeouts & Typed RPC)"]
        LOC["LocationService (Geolocator / Web Fallback)"]
        STYLE["MapStyleLoader (Dark World JSON + Esri Satellite)"]
        MOTION["AnveshanMotion & AnveshanPageRoute"]
        CLI_AUTH["FlutterAuthSessionManager & Serverpod Client"]
    end

    subgraph CL["Communication Layer (aneshannnn_client)"]
        RPC["Serverpod Typed RPC Endpoints (HTTPS/JSON)"]
        STRM["Serverpod Streaming Channel (watchExpedition)"]
    end

    subgraph BL["Backend Layer (aneshannnn_server - Serverpod 4.2.0)"]
        EP_AUTH["EmailIdpEndpoint (Argon2id + JWT)"]
        EP_HER["HeritageEndpoint"]
        EP_CHG["ChallengeEndpoint"]
        EP_EXP["ExpeditionEndpoint"]
        EP_STR["StreetViewEndpoint"]
        EP_PLY["PlayerEndpoint"]
        SVC_PROG["ProgressionService & Geo/XP Utils"]
        SVC_SEED["Seeders & HeritageDeduplicationService"]
    end

    subgraph DL["Database & Cache Layer"]
        PG[("PostgreSQL 16\nuser_profiles, player_progress,\nheritage_sites, heritage_enrichments,\nhistorical_facts, challenges,\nchallenge_submissions, expeditions,\nexpedition_members, expedition_destinations,\nexpedition_states, expedition_geo_guesses,\nmystery_locations, street_view_*")]
        RED[("Redis 6.2\nReal-Time Pub/Sub & Caching")]
    end

    subgraph EL["External Services Layer"]
        OFM["OpenFreeMap (Vector Tiles & Fonts)"]
        ESRI["Esri World Imagery (Satellite Tiles)"]
        MAP["Mapillary Graph API v4"]
        WIKI["Wikipedia / Wikidata / Wikimedia Commons"]
        SMTP["Gmail SMTP (STARTTLS Port 587)"]
        UNESCO["UNESCO whc001 Dataset (CC BY-SA 4.0)"]
    end

    UI_AUTH --> CLI_AUTH
    UI_SHELL --> UI_EXP & UI_CHG & UI_MP & UI_PROF
    UI_EXP --> UI_DET
    UI_CHG --> UI_GEO
    UI_EXP & UI_DET & UI_CHG & UI_GEO & UI_MP & UI_PROF --> SVC
    UI_EXP & UI_MP --> LOC
    UI_EXP & UI_GEO & UI_MP --> STYLE
    UI_SHELL --> MOTION

    SVC --> RPC
    UI_MP --> STRM
    CLI_AUTH --> RPC

    RPC --> EP_AUTH & EP_HER & EP_CHG & EP_EXP & EP_STR & EP_PLY
    STRM <--> EP_EXP
    EP_CHG & EP_EXP & EP_STR --> SVC_PROG
    EP_HER & EP_CHG & EP_EXP & EP_STR & EP_PLY --> PG
    EP_EXP <--> RED
    SVC_SEED --> PG & UNESCO

    EP_AUTH --> SMTP
    EP_HER & EP_STR --> MAP & WIKI
    UI_EXP & UI_GEO & UI_MP --> OFM & ESRI
```

---

## Core User & Data Flows

### A. User Authentication Flow

```mermaid
flowchart LR
    A["Launch KAALQUEST"] --> B{"Saved Session Valid?"}
    B -- Yes --> C["client.player.ensureMyProfile()"]
    B -- No --> D["SignInScreen: Register / Login / OTP"]
    D --> E["EmailIdpEndpoint (Argon2id + Gmail SMTP OTP)"]
    E -- "Invalid Code / Password" --> F["Show Auth Error & Retry"]
    F --> D
    E -- Verified --> G["JWT Session Issued"]
    G --> C
    C --> H{"Profile Exists?"}
    H -- No --> I["Idempotent Transaction: Create UserProfile + PlayerProgress"]
    H -- Yes --> J["Load HomeShell"]
    I --> J
```

### B. Heritage Discovery Flow

```mermaid
flowchart LR
    A["Open Explore Tab"] --> B["Load MapStyleLoader + Request Foreground GPS"]
    B --> C["HeritageEndpoint.queryGlobalSites (Zoom + Bounds + Filters)"]
    C -- Error / Timeout --> D["Show Error Banner + Retry Button"]
    D --> C
    C -- Success --> E["Sync Teardrop Pins / Clusters on MapLibre"]
    E --> F["Render Synchronized Vertical Heritage List"]
    F --> G["Tap Pin or Card"]
    G --> H["HeritageDetailScreen (Enrichment, Facts, Gallery, Mapillary)"]
```

### C. Quiz & Gamification Flow

```mermaid
flowchart LR
    A["Select Country / Category / Heritage Site"] --> B["ChallengeEndpoint.getChallengesForSite (Sanitized)"]
    B --> C["Display Question / Image / Options"]
    C --> D["Submit Answer to Server"]
    D --> E["Server Validates Expected Answer"]
    E -- Correct & First Approval --> F["Award XP + Update Level & Rank"]
    E -- Already Completed --> G["Record Attempt (0 Duplicate XP)"]
    E -- Incorrect --> H["Record Rejected Attempt (0 XP)"]
    F --> I["ProgressionService Evaluates Achievements & Titles"]
    F & G & H --> J["Return Explanation + Attribution & Auto-Advance"]
```

### D. Multiplayer Expedition Flow

```mermaid
stateDiagram-v2
    [*] --> lobby: createExpedition / joinExpedition
    lobby --> heritageIntro: Host startExpedition
    heritageIntro --> heritageVideo: advanceStage
    heritageVideo --> historicalDiscovery: advanceStage
    historicalDiscovery --> teamQuiz: advanceStage
    teamQuiz --> teamQuiz: Next synchronized question (up to 4)
    teamQuiz --> geoguessr: All quiz rounds done
    geoguessr --> siteResults: advanceStage (1 km Haversine scoring)
    siteResults --> nextSite: advanceStage
    nextSite --> heritageIntro: More destinations in itinerary
    nextSite --> completed: Final destination finished
    completed --> [*]
```

### E. Global GeoGuessr Flow

```mermaid
flowchart LR
    A["Start 5-Round GeoGuessr"] --> B["StreetViewEndpoint.startGame (Global Pool, Country Diversity, Anti-Repeat)"]
    B --> C["Resolve Mapillary Street Photo or Verified UNESCO Photo"]
    C --> D["Send Sanitized Round View (No Target Coordinates)"]
    D --> E["Player Selects Monument & Pins Guess on MapLibre (60s Timer)"]
    E --> F["submitGuess -> Server Haversine Distance & 1 km Check"]
    F --> G["Reveal Actual Location, Distance, Score & Award XP"]
```

---

## Technology Stack

| Category | Technology |
|---|---|
| **Mobile & Web Frontend** | Flutter (`^3.44.4`), Dart (`^3.12.2`) |
| **Backend Framework** | Serverpod `4.2.0` (`serverpod`, `serverpod_cloud_storage`) |
| **Authentication** | `serverpod_auth_idp_server` & `serverpod_auth_idp_flutter` (`4.2.0`, Email + Argon2id + JWT) |
| **Database & Cache** | PostgreSQL 16 (`ghcr.io/serverpod/postgres:16`), Redis `6.2.6` |
| **Interactive Mapping** | `maplibre_gl: ^0.28.1`, `flutter_map: ^8.4.0`, `latlong2: ^0.10.1` |
| **Map Styles & Satellite** | OpenFreeMap vector tiles & fonts, Esri World Imagery raster tiles |
| **Street-Level & Media APIs** | Mapillary Graph API v4, Wikipedia REST API, Wikidata SPARQL, Wikimedia Commons |
| **Geolocation** | `geolocator: ^14.0.1` (foreground GPS with conditional Web fallback) |
| **Email Delivery** | Gmail SMTP (`smtp.gmail.com:587`, STARTTLS) |
| **Containerization & Testing** | Docker Compose, `serverpod_test: 4.2.0`, `test: ^1.25.5`, `flutter_test` |

---

## Project Structure

```text
.
├── aneshannnn_flutter/          # KAALQUEST Flutter client (Android, iOS, Web)
│   ├── assets/map_styles/       # Bundled MapLibre dark world Style JSON
│   ├── lib/screens/             # Explore, Challenges, GeoGuessr, Expeditions, Profile, Sign-In
│   ├── lib/services/            # AnveshanService (typed RPC + timeouts), LocationService
│   ├── lib/widgets/             # Map overlays, Expedition stages, StreetViewPanorama, Transitions
│   └── test/                    # Flutter widget & navigation tests
├── aneshannnn_client/           # Auto-generated Serverpod protocol & endpoint client
├── aneshannnn_server/           # Serverpod 4.2.0 backend
│   ├── assets/data/             # Official UNESCO whc001 dataset (CC BY-SA 4.0)
│   ├── config/                  # development.yaml, production.yaml, passwords.yaml (gitignored)
│   ├── lib/src/endpoints/       # Heritage, Challenge, Expedition, StreetView, Player endpoints
│   ├── lib/src/models/          # .spy.yaml database & DTO models
│   ├── lib/src/services/        # Seeders, Deduplication, Progression, Mapillary, Wiki, SMTP
│   ├── migrations/              # Additive PostgreSQL migrations
│   └── test/                    # Unit & integration test suites
└── .gitignore                   # Root exclusions for passwords, .env, keystores, and build artifacts
```

---

## Setup & Local Development

### Prerequisites
- Flutter SDK (`3.44+`) and Dart SDK (`3.12+`)
- Docker Desktop (running PostgreSQL 16 and Redis 6.2)
- Serverpod CLI `4.2.0` (`dart pub global activate serverpod_cli 4.2.0`)

### 1. Start Database & Cache
```powershell
cd aneshannnn_server
docker compose up -d
```

### 2. Configure Local Secrets
Create/populate `aneshannnn_server/config/passwords.yaml` (never committed to Git):
- `database`, `redis`, `serviceSecret` (matching `docker-compose.yaml`)
- `emailSecretHashPepper`, `jwtHmacSha512PrivateKey`, `jwtRefreshTokenHashPepper`
- `gmailSmtpUsername`, `gmailSmtpAppPassword` (Gmail App Password for OTP delivery)
- `mapillaryAccessToken` (optional server-side Mapillary Graph API v4 token)

### 3. Apply Migrations & Start Backend
```powershell
cd aneshannnn_server
dart pub get
dart run bin/main.dart --apply-migrations --role=maintenance
dart run bin/main.dart
```
The server starts on `http://localhost:8080` (API), `8081` (Insights), and `8082` (Web) and idempotently seeds verified heritage sites, challenges, historical facts, and mystery locations on first startup.

### 4. Run KAALQUEST Flutter App
```powershell
cd aneshannnn_flutter
flutter pub get
# Desktop / Emulator:
flutter run
# Physical Android device on same Wi-Fi (replace with host LAN IP):
flutter run --dart-define=SERVER_URL=http://<HOST_LAN_IP>:8080/
```

---

## Security Architecture

- **Zero Client-Side Secrets**: SMTP credentials, Mapillary OAuth tokens, JWT private keys, and DB/Redis passwords reside exclusively in `aneshannnn_server/config/passwords.yaml` (gitignored) or Serverpod Cloud secret storage.
- **Server-Authoritative Gameplay**: Expected quiz answers and explanations are stripped before delivery and returned only after submission. GeoGuessr target coordinates are never sent in `StreetViewRoundView`. XP, levels, achievements, and 1 km Haversine scoring are computed inside PostgreSQL transactions with row-level locking (`LockMode.forUpdate`) to prevent duplicate XP awards.
- **GitHub & Keystore Protection**: Root and server `.gitignore` rules exclude `passwords.yaml`, `.env*`, `*.jks`, `*.keystore`, `*.pem`, `*.key`, and `key.properties`.

---

## Testing

```powershell
# Server static analysis & full integration/unit test suite (49 tests)
cd aneshannnn_server
dart analyze
dart test

# Client static analysis
cd ..\aneshannnn_client
dart analyze

# Flutter static analysis & widget test suite (27 tests)
cd ..\aneshannnn_flutter
flutter analyze
flutter test
```

---

## Serverpod Cloud Deployment

```powershell
cd aneshannnn_server
serverpod cloud auth login
serverpod cloud launch
serverpod cloud password set emailSecretHashPepper
serverpod cloud password set jwtHmacSha512PrivateKey
serverpod cloud password set jwtRefreshTokenHashPepper
serverpod cloud password set gmailSmtpUsername
serverpod cloud password set gmailSmtpAppPassword
serverpod cloud password set mapillaryAccessToken
serverpod cloud deploy
```

---

## Roadmap

- Complete interactive physical-device verification of Serverpod Cloud production endpoints.
- Expand community-verified heritage media and regional cultural trail packs.
- Add offline caching for downloaded heritage briefs and site maps.
- Introduce seasonal heritage expedition tournaments.

---

## Data Attribution & Licensing

- **UNESCO World Heritage Centre**: Official World Heritage List (`whc001`, [data.unesco.org](https://data.unesco.org/explore/assets/whc001/)), licensed under **CC BY-SA 4.0**.
- **Map Data & Satellite Imagery**: **OpenFreeMap** / **OpenStreetMap** contributors, **Esri, Maxar, Earthstar Geographics**, **Mapillary**, and **Wikimedia Commons / Wikipedia** contributors.
#   K A A L Q U E S T  
 #   K A A L Q U E S T  
 