# KAALQUEST System Architecture

KAALQUEST uses a three-package Serverpod 4.2.0 monorepo workspace:

- `aneshannnn_flutter`: Flutter client targeting Android, iOS, and Web.
- `aneshannnn_client`: Auto-generated Serverpod protocol DTOs and typed RPC/streaming client.
- `aneshannnn_server`: Serverpod 4.2.0 backend, PostgreSQL 16 persistence, Redis 6.2 pub/sub, seeders, and external API integrations.

---

## 1. Layered Architecture

```mermaid
flowchart TB
    subgraph PL["Presentation Layer (aneshannnn_flutter)"]
        AUTH_UI["SignInScreen (Email + OTP)"]
        SHELL["HomeShell (IndexedStack + Floating Capsule Dock)"]
        EXP_UI["ExploreScreen (MapLibre + Vertical List + Style Switcher)"]
        DET_UI["HeritageDetailScreen (Facts, Gallery, Street Imagery)"]
        CHG_UI["ChallengesScreen & ChallengeDetailScreen"]
        GEO_UI["StreetViewGameScreen (GeoGuessr)"]
        MP_UI["ExpeditionsScreen & ExpeditionRoomScreen"]
        PROF_UI["ProfileScreen (XP, Titles, Achievements, Leaderboards)"]
    end

    subgraph AL["Application & Client Layer"]
        SVC["AnveshanService (Typed RPC + 15s Timeouts)"]
        LOC["LocationService (location_service_io / location_service_web)"]
        STYLE["MapStyleLoader (Dark World JSON + Esri Satellite Hybrid)"]
        TRANS["AnveshanMotion & AnveshanPageRoute"]
        SESS["FlutterAuthSessionManager & Serverpod Client"]
    end

    subgraph BL["Backend Layer (aneshannnn_server)"]
        EP_AUTH["EmailIdpEndpoint (Argon2id + JWT)"]
        EP_HER["HeritageEndpoint"]
        EP_CHG["ChallengeEndpoint"]
        EP_EXP["ExpeditionEndpoint (RPC + watchExpedition Stream)"]
        EP_STR["StreetViewEndpoint"]
        EP_PLY["PlayerEndpoint"]
        PROG["ProgressionService & Geo/XP Utils"]
        SEED["Seeders & HeritageDeduplicationService"]
    end

    subgraph DL["Data & Messaging Layer"]
        PG[("PostgreSQL 16")]
        RD[("Redis 6.2")]
    end

    subgraph EL["External Services"]
        OFM["OpenFreeMap"]
        ESRI["Esri World Imagery"]
        MAP["Mapillary Graph API v4"]
        WIKI["Wikipedia / Wikidata / Wikimedia Commons"]
        SMTP["Gmail SMTP (STARTTLS 587)"]
        UNESCO["UNESCO whc001 Dataset"]
    end

    AUTH_UI --> SESS
    SHELL --> EXP_UI & CHG_UI & MP_UI & PROF_UI
    EXP_UI --> DET_UI
    CHG_UI --> GEO_UI
    EXP_UI & DET_UI & CHG_UI & GEO_UI & MP_UI & PROF_UI --> SVC
    EXP_UI & MP_UI --> LOC
    EXP_UI & GEO_UI & MP_UI --> STYLE
    SHELL --> TRANS
    SVC --> EP_HER & EP_CHG & EP_EXP & EP_STR & EP_PLY
    SESS --> EP_AUTH
    MP_UI <--> EP_EXP
    EP_CHG & EP_EXP & EP_STR --> PROG
    EP_HER & EP_CHG & EP_EXP & EP_STR & EP_PLY --> PG
    EP_EXP <--> RD
    SEED --> PG & UNESCO
    EP_AUTH --> SMTP
    EP_HER & EP_STR --> MAP & WIKI
    EXP_UI & GEO_UI & MP_UI --> OFM & ESRI
```

---

## 2. Key Architectural Decisions

- **MapLibre Lifecycle Isolation (`HomeShell` + `ExploreScreen`)**: `HomeShell` uses `resizeToAvoidBottomInset: false`, `IndexedStack`, and `_KeyboardInsetPad` on non-map tabs so opening the soft keyboard or switching tabs never resizes or recreates `_ExploreMapSurface` (`MapLibreMap` with `GlobalKey`).
- **Platform-Safe GPS (`LocationService`)**: Conditional imports (`location_service_io.dart` using `geolocator: ^14.0.1` vs `location_service_web.dart` returning `LocationAccessStatus.unsupported`) keep Flutter Web and Android compiling from the same interface without fabricating coordinates.
- **Server-Authoritative Gameplay**: All quiz answers, explanations, XP awards, achievement unlocks, 1 km Haversine GeoGuessr validations, and multiplayer stage transitions run on Serverpod inside PostgreSQL transactions (`LockMode.forUpdate` where concurrency-sensitive).
