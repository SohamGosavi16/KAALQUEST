# KAALQUEST — Engineering Decisions (ADR Summary)

This document records the concrete technical decisions behind KAALQUEST, backed by the actual implementation in `aneshannnn_flutter`, `aneshannnn_server`, and `aneshannnn_client`.

---

## 1. Why Serverpod 4.2.0 Was Selected

- **Single language across stack**: Both the Flutter client and backend run Dart (`^3.12.2` workspace), sharing strongly typed models via `.spy.yaml` files and generated RPC clients (`aneshannnn_client`) with compile-time contract checks.
- **Built-in auth, ORM, streaming, and web server**:
  - `serverpod_auth_idp_server` handles JWTs, Argon2id password hashing, and email/OTP verification (`aneshannnn_server/lib/server.dart`).
  - Built-in Relic web server serves the Flutter Web SPA (`FlutterRoute`), runtime config (`/assets/assets/config.json`), and the same-origin image proxy (`/image-proxy`) from a single deployment.
  - Native WebSocket streaming powers live multiplayer expedition updates without standing up a separate Socket.IO or Firebase backend.
- **Serverpod Cloud compatibility**: Runs production monolith deployments with managed PostgreSQL and secret injection (`scloud password`).

## 2. Why MapLibre GL Was Selected Over Paid Google Maps

- **Zero per-load map billing**: `maplibre_gl: ^0.28.1` renders OpenFreeMap vector tiles and Esri World Imagery hybrid satellite layers (`aneshannnn_flutter/lib/utils/map_style_loader.dart`) without Google Maps API keys or per-tile charges.
- **Full style & interaction control**: Supports custom dark-navy map styling (`assets/map_styles/anveshan_dark_world.json`), compact **Default / Satellite** toggling without recreating the map controller, custom `#087EFF` teardrop pins, draggable guess pins, and cross-platform support (Android + Flutter Web).
- **Testability**: `StreetViewGameScreen` accepts an injectable `TileProvider` so widget tests run deterministically offline without live tile servers.

## 3. Why PostgreSQL Is Used

- **Structured, relational domain**: Heritage sites, component locations, historical facts, challenges, submissions, expeditions, members, GeoGuessr rounds, guesses, and player progress have clear foreign-key relationships and transactional invariants (`aneshannnn_server/lib/src/models/*.spy.yaml`).
- **Concurrency safety**: Row-level locks (`LockMode.forUpdate`) inside `session.db.transaction(...)` prevent duplicate GeoGuessr guess submissions, double XP awards, and race conditions during simultaneous multiplayer actions (`street_view_endpoint.dart`, `progression_service.dart`).
- **Query efficiency**: `HeritageEndpoint.listCountries()` uses a column-only `SELECT DISTINCT "country"` query, and `queryGlobalSites()` pushes category/country/district/bounding-box filters to SQL rather than shipping all 1,323 full rows over the wire.

## 4. Why GeoGuessr Uses Haversine Distance

- **Exact, fast, zero-cost geometry**: `haversineDistanceMeters()` (`aneshannnn_server/lib/src/utils/geo_utils.dart`) computes great-circle distance on WGS84 coordinates in microseconds with no external routing/geocoding API calls.
- **Deterministic anti-cheat evaluation**: The server validates guesses against stored coordinates (which are stripped from `StreetViewRoundView` before submission), avoiding client tampering.
- **Supporting bbox pre-filter**: `computeBoundingBox()` pairs with Haversine for indexed SQL candidate lookups in `HeritageEndpoint.findNearby()` and Mapillary radius queries.

## 5. How Multiplayer Synchronization Works

- **Server-authoritative room state**: `ExpeditionEndpoint` persists lobby membership, destination proposals, votes, itinerary ordering, and stage transitions (`heritageIntro` → `heritageVideo` → `historicalDiscovery` → `teamQuiz` → `geoguessr` → `siteResults` → `nextSite` → `completed`).
- **Real-time event stream**: Clients subscribe to `watchExpedition` (Serverpod stream backed by `expedition_events.dart`), receiving updates whenever members join, vote, move, submit answers, or advance stages.
- **No external message broker required for single-instance deployment**: Redis is supported in config (`production.yaml`) and disabled by default (`enabled: false`), keeping cloud hosting simple while supporting scale-out when enabled.

## 6. How External Heritage Imagery Is Retrieved

- **Strict priority chain** (`MysteryLocationSeeder.refreshLocationImagery()`):
  1. **Mapillary Graph API v4** (`MapillaryService`): searches `250m` around the site, widens once to `750m` if empty, prefers panoramic images, enforces `https://` URLs, validates `oe=` signed CDN expiry timestamps with a 30-minute safety buffer, and keeps `mapillaryAccessToken` strictly server-side.
  2. **Wikimedia Commons MediaWiki API** (`WikimediaCommonsService`): uses site name and optional `cityHint` (not hardcoded to India) to fetch attributed, licensed monument photos.
  3. **UNESCO World Heritage OpenData** (`externalImageUrl` seeded by `UnescoGlobalSeeder`): fallback photograph when live API lookups return no result or fail.
- **On-demand refresh**: `StreetViewEndpoint.startGame()` refreshes round 1 synchronously so game launch is not blocked by rounds 2–5; `getRound()` refreshes subsequent rounds on demand if missing, stale (`>= 12h`), or `oe=`-expired.
- **Zero fabricated imagery**: No AI-generated or placeholder monument photos are substituted when external imagery is unavailable.

## 7. Why the Same-Origin Image Proxy Exists

- **Verified browser root cause**: Live header probes confirmed that `whc.unesco.org` does **not** return `Access-Control-Allow-Origin` and rejects Cloudflare requests without a descriptive `User-Agent` (`403` with `Cross-Origin-Resource-Policy: same-origin`), while Flutter Web forbids setting `User-Agent` in Fetch/XHR.
- **Minimal proxy scope**: On Flutter Web, `StreetViewPanorama` routes `whc.unesco.org` through same-origin `/image-proxy` (`aneshannnn_server/lib/src/web/routes/image_proxy_route.dart`). `upload.wikimedia.org` and `*.fbcdn.net` already return `Access-Control-Allow-Origin: *` and load directly (with proxy fallback on **Retry**). Android loads directly with a descriptive `User-Agent`.
- **SSRF & security hardening**:
  - HTTPS-only, port 443/default, no `userInfo`, max URL length `2048`.
  - Exact host and path allowlists (`whc.unesco.org` `/document/<digits>` or `/uploads/`, `upload.wikimedia.org` `/wikipedia/commons/`, `*.fbcdn.net`, `*.mapillary.com`), rejecting `..` traversal.
  - DNS lookup before every request and up to 3 manually validated redirects, blocking IP literals, loopback, link-local, multicast, CGNAT, RFC1918 IPv4, `fc00::/7`, `fe80::/10`, and IPv4-mapped IPv6.
  - Strict raster MIME allowlist (excludes `image/svg+xml`), `10 MB` cap, `8s`/`12s`/`20s` timeouts, bounded in-memory cache (`32` entries, `10 min` TTL, `≤ 4 MB` each), and safe logs without query strings or tokens.

## 8. How Scoring and XP Are Calculated

- **GeoGuessr round score** (`StreetViewEndpoint`, max `5,000` pts/round):
  - Monument identification: **`2,000`** pts if exact match and not timed out (2-second network grace past `expiresAt`).
  - Location pin accuracy: `clamp(round(3000 * exp(-distanceKm / 5.0)), 0, 3000)`.
  - Completion XP: `clamp(totalScore ~/ 100, 10, 250)` awarded once per completed game.
- **Level & rank formula** (`aneshannnn_server/lib/src/utils/xp_utils.dart`):
  - `level = (totalXp ~/ 250) + 1` (level 1 at 0 XP).
  - Rank titles map deterministically from level thresholds (`Novice Explorer` → `Field Explorer` → `Lore Seeker` → `Chronicle Keeper` → `Heritage Master` → `Grand Historian`).
- **Achievements** (`ProgressionService.catalog`): Seven immutable rule-based definitions evaluated and unlocked inside a locked `PlayerProgress` transaction to prevent duplicate XP rewards.

## 9. How Security and Authentication Are Enforced

- **Endpoint auth**: Protected endpoints set `requireLogin => true` and call `requireUserProfile(session)` before reading or mutating user-owned records.
- **Secrets isolation**: Production keys (`database`, `serviceSecret`, auth peppers/keys, `mapillaryAccessToken`, email credentials) live exclusively in Serverpod Cloud secrets or gitignored `config/passwords.yaml`.
- **Android release permissions**: `aneshannnn_flutter/android/app/src/main/AndroidManifest.xml` explicitly declares `android.permission.INTERNET` alongside foreground-only location permissions.
- **Anti-leak & anti-tamper**: Quiz answers and GeoGuessr target coordinates are excluded from pre-submission DTOs; duplicate submissions are rejected under row locks.
- **Zero runtime AI dependency**: All decisions, validation, scoring, and content retrieval are deterministic — documented transparently in [AI_USAGE_DISCLOSURE.md](AI_USAGE_DISCLOSURE.md).
