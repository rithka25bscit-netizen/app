# Mealiva

**Mealiva** is an offline-first community meal sharing, food discovery, and meal planning application built with Flutter (Material 3) and backed by a lightweight Python + SQLite REST API.

---

## Localhost Preview

- **Clickable Prototype:** `http://127.0.0.1:8080/index.html` (served from `Common-Template/prototype/`)
- **Backend API:** `http://127.0.0.1:8081` (run `python Common-Template\backend\server.py`)

---

## Working Flow (User Journey)

```text
[1. Register / Login]
   Create account (name, email, password, area, role, dietary tags, allergens)
   or sign in with existing credentials
        |
        v
[2. Discover Meals (Home Dashboard)]
   View available meals & remaining portions nearby
   Search by dish/area or filter by Veg, Vegan, Gluten-Free, Allergen-Safe
        |
        v
[3. Meal Details & Request]
   Inspect freshness (Prepared / Pickup By), dietary & allergen safety
   Choose portion count + optional pickup note -> Submit Request (Pending)
        |
        v
[4. Share Meal (Donor Flow)]
   Post surplus meal (dish name, portions, dietary/allergen tags, area, pickup window)
   Manage active posts (Pause / Resume / Close)
        |
        v
[5. Request Management & Privacy Reveal]
   Donor reviews Incoming requests -> Accept / Decline / Mark Completed
   Accepting decrements remaining portions; private pickup instructions unlock for Receiver
        |
        v
[6. Notifications & Profile]
   Receive alerts for new meals, new requests, and status updates
   Update profile details, dietary/allergen defaults, and Light/Dark/System theme
```

---

## Technical Flow (Architecture)

```text
+-------------------------------------------------------------------+
| Flutter UI Layer (Common-Template/Source-Code/lib/screens/)       |
|  LoginPage | RegisterPage | HomeDashboardPage | ShareMealPage     |
|  MealDetailPage | RequestsPage | NotificationsPage | ProfilePage  |
+-------------------------------------------------------------------+
                                 |
                                 v
+-------------------------------------------------------------------+
| State & Service Layer (Common-Template/Source-Code/lib/services/) |
|  AuthService (SHA-256) | MealService | RequestService             |
|  NotificationService   | BackendClient (HTTP)                     |
+-------------------------------------------------------------------+
                 |                               |
                 v                               v
+---------------------------------+  +------------------------------+
| Offline-First Local Storage     |  | Local REST Backend           |
|  shared_preferences (JSON)      |  |  Common-Template/backend/    |
+---------------------------------+  |  server.py (port 8081)       |
                                     +------------------------------+
                                                 |
                                                 v
                                     +------------------------------+
                                     | SQLite Database              |
                                     |  Common-Template/database/   |
                                     |  schema.sql -> mealiva.db    |
                                     +------------------------------+
```

---

## Building the Android APK

```powershell
cd Common-Template\Source-Code
flutter pub get
flutter analyze
flutter test
flutter build apk --release
Copy-Item build\app\outputs\flutter-apk\app-release.apk ..\apk\mealiva-1.0.0.apk
```
