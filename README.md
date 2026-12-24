# LifeLens (Flutter + Serverpod 4.2.0)

LifeLens is an accessible vision and voice assistant for blind and low-vision users, built with **Flutter** (`lifelens_flutter`), **Serverpod 4.2.0** (`lifelens_server` + `lifelens_client`), and **PostgreSQL**.

## Features
- **7 Accessible Screens:** Home (2×2 jewel-and-pastel grid + Voice Commands), Live Camera (with Night Vision & Web image-upload fallback), Processing, Result (with Repeat / Slower / Stop & Follow-up Q&A), Settings, History, and Help & Safety.
- **Multilingual UI & Speech:** Full **English (`en`)**, **Hindi (`hi`)**, and **Marathi (`mr`)** support with `AtkinsonHyperlegible` and `NotoSansDevanagari` typography.
- **Offline & Cloud Hybrid:**
  - **Android:** On-device offline OCR via ML Kit (Latin + Devanagari), live CameraX preview, hardware torch, and `flutter_tts` / `speech_to_text`.
  - **Web Preview:** Image-upload fallback, software Night Vision filter, and Serverpod-backed Gemini OCR/Vision after explicit cloud consent.
- **Secure Backend:** Gemini API credentials stay on `lifelens_server`; History and Preferences endpoints require Serverpod authentication (`requireLogin => true`) and isolate data per authenticated user.

## Fresh Clone Setup

### 1. Prerequisites
- Flutter SDK (`^3.44.4`) & Dart SDK (`^3.12.2`)
- Serverpod CLI `4.2.0` (`dart pub global activate serverpod_cli 4.2.0`)

### 2. Configure Secrets (Not Tracked in Git)
```sh
cd lifelens_server/config
cp passwords.example.yaml passwords.yaml
```
Edit `lifelens_server/config/passwords.yaml` with your local database/JWT secrets and set `shared.geminiApiKey` (or export `GEMINI_API_KEY` in your shell).

### 3. Install Dependencies & Generate Code
```sh
# From repository root
flutter pub get

# Generate Serverpod protocol & client code
cd lifelens_server
serverpod generate
```

### 4. Apply Database Migrations
```sh
cd lifelens_server
dart run bin/main.dart --mode development --role maintenance --apply-migrations
```

### 5. Run Static Analysis & Tests
```sh
# Server analysis & integration tests (sequential for embedded Postgres)
cd lifelens_server
dart analyze
dart test -j 1

# Flutter analysis & unit/widget tests
cd ../lifelens_flutter
dart analyze
flutter test
```

### 6. Run the App
Open the project in **Serverpod App Studio** (recommended) or start the runner from `lifelens_server`:
```sh
cd lifelens_server
serverpod runner start
```
Then open `http://localhost:8082` (web) or run `lifelens_flutter` on Android (`flutter run`).
