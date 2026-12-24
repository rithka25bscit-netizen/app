# Phase 24 — Application Deployment: Mealiva

**Application Name:** Mealiva  
**Flutter Workspace:** `Common-Template/Source-Code/`  
**Release Output Directory:** `Common-Template/apk/`  
**Backend Server:** `Common-Template/backend/server.py`

---

## 1. Pre-Deployment Verification Checklist

1. Run `powershell -ExecutionPolicy Bypass -File Common-Template\setup\verify_env.ps1` to confirm `flutter`, `dart`, and `adb` are available on `PATH`.
2. From `Common-Template/Source-Code/`, run static analysis and tests:
   ```powershell
   cd Common-Template\Source-Code
   flutter pub get
   flutter analyze
   flutter test
   ```
3. Start the optional local backend + SQLite database:
   ```powershell
   python Common-Template\backend\server.py
   ```

---

## 2. Building Release Artifacts (Android & Web)

### Android APK (Direct Installation)
```powershell
cd Common-Template\Source-Code
flutter build apk --release
Copy-Item build\app\outputs\flutter-apk\app-release.apk ..\apk\mealiva-1.0.0.apk
```

### Android App Bundle (Google Play Store)
```powershell
cd Common-Template\Source-Code
flutter build appbundle --release
Copy-Item build\app\outputs\bundle\release\app-release.aab ..\apk\mealiva-1.0.0.aab
```

### Web Deployment
```powershell
cd Common-Template\Source-Code
flutter build web --release
```

---

## 3. Installation & Usage

- **Android:** Install `Common-Template/apk/mealiva-1.0.0.apk` on a connected device via `adb install Common-Template\apk\mealiva-1.0.0.apk` or transfer the `.apk` directly.
- **Browser Preview:** Open `Common-Template/prototype/index.html` for instant UI/UX walkthroughs, or serve `Common-Template/Source-Code/build/web/` after `flutter build web --release`.
