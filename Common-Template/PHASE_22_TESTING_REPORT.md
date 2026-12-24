# Phase 22 — Testing Report: Mealiva

**Application Name:** Mealiva  
**Flutter Test Suite:** [Source-Code/test/mealiva_test.dart](Source-Code/test/mealiva_test.dart)  
**Backend / SQLite Check:** [backend/server.py](backend/server.py) + [database/schema.sql](database/schema.sql)

---

## 1. Test Coverage Summary

| Area Tested | Test Target | Status | Notes |
|---|---|---|---|
| **SQLite Schema & Backend Init** | `server.init_db()` against `database/schema.sql` | `PASS` | Executed via Python (`DB_INIT_OK`, exit code `0`) |
| **Auth & Profile** | `AuthService` (`register`, `login`, `signOut`, `updateProfile`) | `WRITTEN` | Covered in `Source-Code/test/mealiva_test.dart` |
| **Meals & Requests** | `MealService` + `RequestService` (`addMeal`, `acceptRequest`, `cancelRequest`) | `WRITTEN` | Verifies atomic portion decrement (`Claimed`) & restore (`Available`) |
| **Notifications** | `NotificationService` (`addNotification`, `unreadCount`) | `WRITTEN` | Covered in `Source-Code/test/mealiva_test.dart` |
| **Flutter CLI Runner** | `flutter analyze` & `flutter test` | `BLOCKED (Env)` | `flutter` / `dart` not installed on `PATH` in this environment |

---

## 2. Running Full Flutter Tests Locally

Once Flutter SDK is installed (per Phase 10):

```powershell
cd Common-Template\Source-Code
flutter pub get
flutter analyze
flutter test
```
