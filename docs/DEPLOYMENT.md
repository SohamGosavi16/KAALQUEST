# KAALQUEST Serverpod Cloud Deployment Guide

## Current Status
- **Local Backend**: Operational (`Serverpod 4.2.0` + Docker PostgreSQL 16 + Redis 6.2)
- **GitHub Repository**: Local Git initialized (`main` branch, 0 commits; awaiting initial commit/push approval)
- **Serverpod Cloud CLI**: Installed (`serverpod cloud` 4.2.0)
- **Cloud Auth / Project / Live Deploy**: **Pending** interactive browser login (`serverpod cloud auth login`), project launch (`serverpod cloud launch`), secret entry, and `serverpod cloud deploy`.

---

## Deployment Steps

1. **Authenticate with Serverpod Cloud** (interactive browser sign-in):
   ```powershell
   cd D:\aneshannnn\aneshannnn_server
   serverpod cloud auth login
   ```
2. **Launch Cloud Project** (select unique project ID, keep managed PostgreSQL enabled):
   ```powershell
   serverpod cloud launch
   ```
3. **Configure Production Secrets** (never reuse local dev secrets or commit `passwords.yaml`):
   ```powershell
   serverpod cloud password set emailSecretHashPepper
   serverpod cloud password set jwtHmacSha512PrivateKey
   serverpod cloud password set jwtRefreshTokenHashPepper
   serverpod cloud password set gmailSmtpUsername
   serverpod cloud password set gmailSmtpAppPassword
   serverpod cloud password set mapillaryAccessToken
   ```
4. **Deploy Backend**:
   ```powershell
   serverpod cloud deploy
   ```
5. **Configure Production Flutter Build** (using the deployed Cloud API URL):
   ```powershell
   cd D:\aneshannnn\aneshannnn_flutter
   flutter build apk --release --dart-define=SERVER_URL=https://<PROJECT-ID>.api.serverpod.space/
   ```
