# KAALQUEST Database Architecture

KAALQUEST uses **PostgreSQL 16** managed via **Serverpod 4.2.0** `.spy.yaml` models and additive SQL migrations in `aneshannnn_server/migrations/`.

---

## 1. Entity Relationship Diagram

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
    HeritageSite ||--o{ Expedition : targets
    HeritageSite ||--o{ ExpeditionDestination : listed_in
    HeritageSite ||--o{ MysteryLocation : maps_to

    Challenge ||--o{ ChallengeSubmission : receives

    Expedition ||--|| ExpeditionState : tracks
    Expedition ||--o{ ExpeditionMember : includes
    Expedition ||--o{ ExpeditionDestination : itineraries
    Expedition ||--o{ ExpeditionGeoGuess : records
    Expedition ||--o{ ChallengeSubmission : scopes

    StreetViewGame ||--o{ StreetViewRound : contains
    StreetViewRound ||--o{ StreetViewGuess : evaluates
    MysteryLocation ||--o{ StreetViewRound : sources
```

---

## 2. Core Tables (`.spy.yaml`)

| Table | Model | Purpose |
|---|---|---|
| `user_profiles` | `UserProfile` | Player identity linked to `authUserId`, username, display name, bio, language |
| `player_progress` | `PlayerProgress` | Server-authoritative XP, level, rank, selected/unlocked titles, achievements JSON |
| `heritage_sites` | `HeritageSite` | Main UNESCO properties (`isComponent=false`), serial components (`isComponent=true`), regional Indian sites |
| `heritage_enrichments` | `HeritageEnrichment` | Cached Wikipedia, Wikidata, and Wikimedia Commons enrichment metadata |
| `historical_facts` | `HistoricalFact` | Verified historical facts with source attribution per heritage site |
| `challenges` | `Challenge` | Quiz, riddle, photo, and GPS challenges (`mode`: `shared` / `expedition_only`, `explanation`, `sourceAttribution`) |
| `challenge_submissions` | `ChallengeSubmission` | Player attempts, verification status, awarded XP, and revealed explanation |
| `expeditions` | `Expedition` | Multiplayer rooms with `roomCode`, host, status, and primary `heritageSiteId` |
| `expedition_members` | `ExpeditionMember` | Active/inactive party members, roles, scores, and live coordinates |
| `expedition_destinations` | `ExpeditionDestination` | Suggested, voted, and host-ordered itinerary stops |
| `expedition_states` | `ExpeditionState` | Synchronized `ExpeditionStage`, active site/challenge pointers, and stage JSON |
| `expedition_geo_guesses` | `ExpeditionGeoGuess` | Per-player multiplayer GeoGuessr coordinates, Haversine distance, and points |
| `mystery_locations` | `MysteryLocation` | GeoGuessr location pool linked to `heritageSiteId` and Mapillary/UNESCO imagery |
| `street_view_games` | `StreetViewGame` | Solo 5-round GeoGuessr game sessions and totals |
| `street_view_rounds` | `StreetViewRound` | Per-round options, expiry timestamps, and lock state |
| `street_view_guesses` | `StreetViewGuess` | Submitted monument/coordinate guesses and distance/score results |

---

## 3. Startup Seeders & Data Integrity

Seeders run idempotently on server startup in `aneshannnn_server/lib/server.dart`:
1. `HeritageSeeder.seedVerifiedSites`: Seeds foundational Indian & Maharashtra heritage sites.
2. `UnescoGlobalSeeder.seedFromFile`: Imports official UNESCO World Heritage Centre properties and serial components from `assets/data/unesco_whc001.json` (`CC BY-SA 4.0`).
3. `HeritageDeduplicationService.reconcileDuplicates`: Reconciles overlapping records (e.g., `qutub-minar` with `unescoId: 233`) and links serial Indian components to their parent UNESCO properties without deleting user data.
4. `ChallengeSeeder.seedChallenges`: Seeds handcrafted Indian & Maharashtra challenges.
5. `UnescoQuizSeeder.seedGlobalUnescoChallenges`: Batch-seeds site-specific verified quiz, riddle, true/false, image-ID, and `expedition_only` challenges for imported UNESCO properties.
6. `HistoricalFactSeeder.seedRegionalFacts` & `MysteryLocationSeeder.seedFromHeritageSites`: Seeds verified regional facts and GeoGuessr location records.

Verified live PostgreSQL dataset counts:
- **1,323** active main sites (`1,270` UNESCO + `53` regional Indian) across **215** countries
- **5,607** active component locations
- **7,728** active challenges (`2,504` `expedition_only`)
- **150** historical facts
