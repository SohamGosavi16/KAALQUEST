# KAALQUEST Security Architecture

---

## 1. Authentication & Passwords
- Implemented with `serverpod_auth_idp_server` (`EmailIdpConfigFromPasswords`).
- Passwords are hashed using native **Argon2id** (`serverpod_argon2`).
- Sessions use signed JWT access and refresh tokens (`jwtHmacSha512PrivateKey`, `jwtRefreshTokenHashPepper`).
- Registration, password reset, and OTP login verification codes are sent via `GmailSmtpService` over STARTTLS (`smtp.gmail.com:587`) without logging credentials or OTP codes.

## 2. Backend Secret Isolation
- Local secrets reside exclusively in `aneshannnn_server/config/passwords.yaml` (`database`, `redis`, `serviceSecret`, `emailSecretHashPepper`, `jwtHmacSha512PrivateKey`, `jwtRefreshTokenHashPepper`, `gmailSmtpUsername`, `gmailSmtpAppPassword`, `mapillaryAccessToken`).
- `aneshannnn_flutter` contains **zero** API keys, SMTP credentials, JWT keys, or Mapillary tokens.
- `aneshannnn_flutter/assets/config.json` stores only `{"apiUrl": "http://localhost:8080"}`.
- Android release signing in `aneshannnn_flutter/android/app/build.gradle.kts` reads `ANDROID_KEYSTORE_*` environment variables only during `SERVERPOD_APP_BUILD` CI builds.

## 3. Server-Authoritative Gameplay
- `ChallengeEndpoint` strips `expectedAnswer` and `explanation` before returning challenges and validates answers server-side inside PostgreSQL transactions (`LockMode.forUpdate`) to prevent duplicate XP awards.
- `StreetViewEndpoint` never includes `targetLatitude` or `targetLongitude` in `StreetViewRoundView` and computes 1 km Haversine accuracy on the server.
- `ExpeditionEndpoint` enforces `requireLogin`, `requireUserProfile`, and active `ExpeditionMember` checks on all room, location, quiz, and GeoGuessr actions.

## 4. GitHub Secret Protection
Root [.gitignore](file:///d:/aneshannnn/.gitignore) and [aneshannnn_server/.gitignore](file:///d:/aneshannnn/aneshannnn_server/.gitignore) exclude `**/config/passwords.yaml`, `.env`, `.env.*` (with `!.env.example`), `*credentials*.json`, `*.token`, `*.jks`, `*.keystore`, `*.p12`, `*.pem`, `*.key`, and `**/android/key.properties`.
