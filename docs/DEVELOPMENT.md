# KAALQUEST Local Development Guide (Windows PowerShell)

---

## 1. Prerequisites
- **Flutter SDK**: `^3.44.4` (Dart `^3.12.2` / `3.14.3`)
- **Docker Desktop**: Running PostgreSQL 16 and Redis 6.2 containers
- **Serverpod CLI**: `4.2.0` (`dart pub global activate serverpod_cli 4.2.0`)
- **Android Studio / SDK** (for Android builds & physical-device `adb`)

---

## 2. Start PostgreSQL & Redis (Docker)
```powershell
cd D:\aneshannnn\aneshannnn_server
docker compose up -d
docker ps
```
Development ports:
- PostgreSQL: `localhost:8090` (database: `aneshannnn`)
- Redis: `localhost:8091`
- Test PostgreSQL: `localhost:9090` (`aneshannnn_test`)
- Test Redis: `localhost:9091`

---

## 3. Configure Secrets (`config/passwords.yaml`)
Ensure `D:\aneshannnn\aneshannnn_server\config\passwords.yaml` exists locally (never commit this file) with keys for `database`, `redis`, `serviceSecret`, `emailSecretHashPepper`, `jwtHmacSha512PrivateKey`, `jwtRefreshTokenHashPepper`, `gmailSmtpUsername`, `gmailSmtpAppPassword`, and `mapillaryAccessToken`.

---

## 4. Install Dependencies, Generate Code & Apply Migrations
```powershell
cd D:\aneshannnn\aneshannnn_server
dart pub get
serverpod generate
dart run bin/main.dart --apply-migrations --role=maintenance

cd D:\aneshannnn\aneshannnn_flutter
flutter pub get
```

---

## 5. Start the Serverpod Backend
```powershell
cd D:\aneshannnn\aneshannnn_server
dart run bin/main.dart
```
Endpoints listen on:
- API Server: `http://localhost:8080`
- Insights: `http://localhost:8081`
- Web Server: `http://localhost:8082`

---

## 6. Run KAALQUEST Flutter App
- **Windows / Chrome / Android Emulator** (`client.dart` automatically maps `localhost` to `10.0.2.2` on Android emulators):
  ```powershell
  cd D:\aneshannnn\aneshannnn_flutter
  flutter run
  ```
- **Physical Android Device on Same Wi-Fi**:
  Find your laptop LAN IPv4 address (`ipconfig`), ensure Windows Firewall allows inbound TCP port `8080`, and pass `SERVER_URL`:
  ```powershell
  cd D:\aneshannnn\aneshannnn_flutter
  flutter run --dart-define=SERVER_URL=http://<HOST_LAN_IP>:8080/
  # Or build an installable APK:
  flutter build apk --debug --dart-define=SERVER_URL=http://<HOST_LAN_IP>:8080/
  ```
