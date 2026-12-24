# KAALQUEST — AI Usage & Dependency Disclosure

**Last audited:** 2026-12-24  
**Repository:** `KAALQUEST` (`aneshannnn_flutter`, `aneshannnn_server`, `aneshannnn_client`)  
**Stack:** Flutter, Dart, Serverpod 4.2.0, PostgreSQL, Redis (optional), MapLibre GL

---

## Executive Summary

| Category | Status | Details |
| --- | --- | --- |
| **Runtime AI / LLM calls** | **None** | Zero calls to OpenAI, Anthropic, Gemini, Vertex AI, Hugging Face, Ollama, or any other LLM/AI API. |
| **AI / ML SDKs in `pubspec.yaml` / `pubspec.lock`** | **None** | No AI, agent, embedding, or ML packages are installed in the Flutter app, Serverpod backend, or generated client. |
| **Autonomous AI agents / background agents** | **None** | No `FutureCall` jobs, scheduled autonomous agents, or agentic workflows exist in the backend. |
| **AI-assisted development tools** | **Yes (development only)** | AI coding assistance was used during software engineering (debugging, auditing, test writing, and documentation). These tools are **not** bundled into, called by, or required by the running application. |
| **Core functionality without AI** | **100%** | Every feature — auth, global discovery, filters, quizzes, GeoGuessr, multiplayer expeditions, XP, achievements, leaderboards, Flutter Web, and Android — operates entirely with deterministic code, SQL, and standard APIs. |

---

## 1. Runtime AI Dependency Audit

A recursive scan of all `.dart`, `.yaml`, `.yml`, and `.json` files across:

- `aneshannnn_flutter/lib`
- `aneshannnn_server/lib`
- `aneshannnn_server/config`
- `aneshannnn_client/lib`
- `.github`
- `pubspec.lock`

confirmed **0 runtime AI-related integrations**.

| Classification | Count | Notes |
| --- | ---: | --- |
| 1. Essential AI functionality | 0 | None required. |
| 2. Optional AI functionality | 0 | None present. |
| 3. Unnecessary AI dependency | 0 | None to remove. |
| 4. Not AI-related (conventional software) | All | All endpoints, seeders, scoring, search, filtering, map clustering, and external data APIs are deterministic software engineering. |

*(Substring matches observed during automated keyword scanning were ordinary identifiers: `allMembers` in `player_endpoint.dart` and `allMatches` in `unesco_quiz_seeder.dart`.)*

---

## 2. Deterministic Algorithms & Architecture

All core KAALQUEST gameplay and backend logic is server-authoritative and deterministic:

- **Authentication & Authorization**: Built-in Serverpod Auth (`serverpod_auth_idp_server` / JWT + email/OTP verification), server-side `requireUserProfile()` and ownership/role checks.
- **Heritage Discovery & Filtering**: PostgreSQL queries via Serverpod ORM and SQL (`SELECT DISTINCT "country"` in `listCountries()`, SQL `ilike`/bounding-box filtering in `queryGlobalSites()`), plus deterministic spatial grid clustering by zoom level.
- **Deduplication & Seeding**: Idempotent rule-based seeders (`HeritageSeeder`, `UnescoGlobalSeeder`, `HeritageDeduplicationService`, `ChallengeSeeder`, `UnescoQuizSeeder`, `HistoricalFactSeeder`, `MysteryLocationSeeder`) using normalized strings, UNESCO IDs, and coordinate proximity.
- **Quizzes & Challenges**: Rule-based challenge generation from verified UNESCO/regional records, deterministic answer validation, anti-duplicate submission locks, and idempotent XP rewards.
- **GeoGuessr**:
  - Bounded random location selection with recent-game anti-repeat and country diversity.
  - Sanitized round payloads (target coordinates never sent before guess submission).
  - Exact Haversine great-circle distance calculation (`geo_utils.dart`).
  - Rule-based scoring: `2000` points for exact monument match + `clamp(round(3000 * exp(-distanceKm / 5)), 0, 3000)` for location accuracy.
  - Signed Mapillary CDN URL `oe=` expiry detection and automatic refresh/fallback.
- **Multiplayer Expeditions**: Serverpod real-time WebSocket streams (`watchExpedition`), room codes, voting, host ordering, and synchronized stage transitions.
- **Progression, Achievements & Leaderboards**: Deterministic formulas in `xp_utils.dart` (`level = (totalXp ~/ 250) + 1`, threshold-based rank titles) and transactional rule evaluation in `ProgressionService`.
- **Web Image Proxy**: Security-hardened same-origin Relic route (`/image-proxy`) with strict HTTPS, host/path allowlists, SSRF/DNS/private-IP blocking, MIME allowlist, size cap, bounded in-memory cache, and CORS headers for `https://kaalquest.serverpod.space`.

---

## 3. External Non-AI APIs & Services

None of the external services used by KAALQUEST are AI or LLM services:

| Service / Host | Purpose | Runtime Required? |
| --- | --- | --- |
| **Mapillary Graph API v4** (`graph.mapillary.com`, `*.fbcdn.net`) | Street-level imagery lookup for GeoGuessr and site details (token kept strictly server-side). | Optional (falls back to Wikimedia / UNESCO photos). |
| **Wikimedia Commons MediaWiki API** (`commons.wikimedia.org`, `upload.wikimedia.org`) | Monument photographs, credits, and licenses. | Optional fallback / gallery enrichment. |
| **Wikipedia REST API** (`en.wikipedia.org`) | Cached encyclopedia summaries for heritage site detail pages. | Optional enrichment (cached in PostgreSQL). |
| **Wikidata SPARQL** (`query.wikidata.org`) | Structured metadata (construction period, architect, era, designation). | Optional enrichment (cached in PostgreSQL). |
| **UNESCO World Heritage / OpenData** (`whc.unesco.org`, `data.unesco.org`) | Authoritative heritage site dataset and photographs. | Seeded into PostgreSQL; images proxied on Web. |
| **OpenFreeMap & Esri World Imagery** | Vector map tiles, glyphs, and satellite basemap in MapLibre GL. | Map rendering. |
| **Serverpod Cloud Email / Gmail SMTP** | Transactional OTP and verification emails. | Authentication email delivery. |

---

## 4. Development Tooling Transparency

- **AI-assisted development tools** were used during engineering to help inspect code, diagnose production issues (e.g., CodeQL, GeoGuessr imagery loading, CORS proxy, SQL timeout optimization), write regression tests, and draft documentation including this disclosure.
- All changes were reviewed and validated with deterministic tooling: `dart format`, `dart analyze`, server unit/integration tests, Flutter widget tests, and `flutter build web --release`.
- **No AI model, AI agent, prompt template, or LLM API key** is embedded in the application or required in production.

---

## 5. Verification Checklist

- Zero AI/LLM/ML dependencies in `pubspec.yaml` and `pubspec.lock`.
- Zero `FutureCall` or autonomous background agents in `aneshannnn_server`.
- Zero committed secret files (`passwords.yaml`, `.env`, keystores, `local.properties`).
- Production secrets (such as `mapillaryAccessToken`) are stored in Serverpod Cloud environment secrets and are never exposed to Flutter Web or Android clients.
