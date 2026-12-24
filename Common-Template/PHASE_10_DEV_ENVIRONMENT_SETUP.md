# Phase 10 — Development Environment Setup: Mealiva

**Application Name:** Mealiva  
**Platform:** Cross-Platform Mobile & Web (`Common-Template/Source-Code/`)  
**Phase:** Phase 10 — Development Environment Setup  
**Builds On:** [PHASE_9_TECHNOLOGY_SELECTION.md](PHASE_9_TECHNOLOGY_SELECTION.md)

---

## 1. Current Machine Environment Audit

Verified tool status on this Windows workstation (also checkable anytime via [setup/verify_env.ps1](setup/verify_env.ps1)):

| Tool / Component | Status | Verified Detail | Purpose |
|---|---|---|---|
| **Git** | `PASS` | `git version 2.56.1.windows.2` (`origin` -> `app.git`) | Version control & automated GitHub pushes |
| **Python** | `PASS` | `Python 3.15.0` | Runs `update_changelog.py` progression workflow |
| **C++ Compiler (`g++`)** | `PASS` | `g++.exe (MSYS2) 16.2.0` | Compiled Windows session keylogger (`klog.exe`) |
| **VS Code (`code`)** | `PASS` | Installed (`AppData\Local\Programs\Microsoft VS Code`) | Primary IDE & editor |
| **winget** | `PASS` | Installed (`WindowsApps\winget.exe`) | Package manager for installing missing SDKs |
| **Flutter SDK** | `MISSING` | Not found on `PATH` | Required to scaffold/build `Source-Code/` |
| **Dart SDK** | `MISSING` | Not found on `PATH` (bundled with Flutter) | Dart analyzer, formatter, and test runner |
| **Android SDK (`adb`)** | `MISSING` | Not found on `PATH` | Android emulator/device deployment & APK/AAB builds |

---

## 2. Configured Workspace & Automation Tools

The following environment components are already configured and verified in this repository:

1. **Git & GitHub Integration:**
   - Remote `origin` connected to `https://github.com/rithka25bscit-netizen/app.git` tracking `main`.
   - Local Git author identity configured (`user.name`: `rithka25bscit-netizen`).
   - Windows Git Credential Manager authenticated for automatic `git push`.
2. **Commit-Progression & Changelog Automation:**
   - Skill wired at `Common-Template/setup/.agents/skills/commit-progression-changelog-builder/` with [update_changelog.py](setup/.agents/skills/commit-progression-changelog-builder/scripts/update_changelog.py).
   - Every checkpoint creates a primary commit followed by `docs(changelog): record progression for <hash>` and pushes to `origin`.
3. **Session Keylogger Tooling:**
   - Built `klog.exe` in `Common-Template/setup/keylogger/Windows/` with `logs/*.log` gitignored and tracked via [check.ps1](setup/keylogger/Windows/check.ps1).
4. **Environment Verification Script:**
   - Added [setup/verify_env.ps1](setup/verify_env.ps1) to audit installed SDKs, Git config, and keylogger status in one command.

---

## 3. Installing & Configuring Missing Flutter / Android Tools

Run the following steps in PowerShell on Windows to install the remaining mobile build tools selected in Phase 9:

### Step 1: Install Flutter SDK (includes Dart)
```powershell
winget install --id Google.Flutter -e
```
*(Or extract the Flutter Windows ZIP to `C:\dev\flutter` and add `C:\dev\flutter\bin` to User `PATH`.)*

### Step 2: Install Android Studio & Android SDK (`adb`)
```powershell
winget install --id Google.AndroidStudio -e
```
Open Android Studio once to complete the SDK setup wizard (Android SDK Platform, Platform-Tools/`adb`, and Build-Tools), then run:
```powershell
flutter doctor --android-licenses
flutter doctor -v
```

### Step 3: VS Code Extensions & Flutter Scaffolding
Install the recommended VS Code extensions:
```powershell
code --install-extension Dart-Code.dart-code
code --install-extension Dart-Code.flutter
```
Once `flutter doctor` passes, initialize the app inside `Common-Template/Source-Code/`:
```powershell
cd Common-Template\Source-Code
flutter create . --project-name mealiva --org com.example --platforms=android,web
flutter pub get
```

---

## 4. Configuring the Sharing & Request Workflow Environment

To test and develop Mealiva's **Meal Sharing** and **Request Management** features cleanly across the prototype and Flutter app:

1. **Local Storage & Repository Mode (v1.0 Offline-First):**
   - Configure local key-value/JSON repositories (`shared_preferences`) for `auth_session`, `meal_listings`, `meal_requests`, `meal_plans`, and `grocery_items`.
2. **Pre-Seeded Test Personas (Dev/QA Config):**
   - **Donor Account:** `ananya@mealiva.app` (`Area: North Campus`) with active `Available` listings (`Vegetable Pulao & Raita`).
   - **Receiver Role Test Flow:** Request `1` portion on `Discover` -> verify `Pending` state in `Requests (Outgoing)`.
   - **Donor Approval Test Flow:** Switch to `Requests (Incoming)` -> `Accept` -> verify `remainingPortions` decrements atomically and `pickupInstructions` unlock for the receiver.
3. **Safety & Privacy Environment Rules:**
   - Public listings expose only `areaLabel` (`North Campus`), keeping `pickupInstructions` hidden until request status is `Accepted`.
   - Zero-portion listings automatically lock as `Claimed` to prevent duplicate requests.
   - Never commit `android/local.properties`, API keys, or `.log` files (enforced by `.gitignore`).

---

## 5. Verification Command

Run anytime from the repository root to verify tool readiness:

```powershell
powershell -ExecutionPolicy Bypass -File Common-Template\setup\verify_env.ps1
```
