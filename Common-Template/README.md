# Common-Template — Mealiva

This directory contains the Mealiva Flutter application (`Source-Code/`), clickable prototype (`prototype/`), SQLite schema (`database/schema.sql`), Python backend (`backend/server.py`), release output folder (`apk/`), and phase-by-phase documentation (`PHASE_1`–`PHASE_25`).

---

## Working Flow

1. **Auth (`RegisterPage` / `LoginPage`):** Users register with area, role, dietary preferences, and allergen exclusions, or sign in with hashed credentials.
2. **Discover (`HomeDashboardPage`):** Users browse available meals, search by keyword/area, and filter by dietary tags or `Allergen-Safe`.
3. **Meal Details (`MealDetailPage`):** Users inspect portion progress, freshness timestamps, allergens, and submit a portion request.
4. **Share (`ShareMealPage`):** Donors post new meals and pause, resume, or close their listings.
5. **Requests (`RequestsPage`):** Donors accept/decline/complete incoming requests (updating portions atomically); receivers track status and view unlocked pickup instructions once `Accepted`.
6. **Notifications (`NotificationsPage`) & Profile (`ProfilePage`):** In-app alerts for new meals/requests/updates and editable profile/theme settings.

---

## Technical Flow

- **Frontend:** Flutter Material 3 (`Source-Code/lib/`) using `ChangeNotifier` services (`AuthService`, `MealService`, `RequestService`, `NotificationService`) backed by `shared_preferences`.
- **Backend & Database:** `backend/server.py` (Python HTTP server on `http://127.0.0.1:8081`) connected to SQLite (`database/schema.sql`) via `BackendClient`.
- **Clickable Prototype:** `prototype/index.html` (servable locally on `http://127.0.0.1:8080/index.html`).
