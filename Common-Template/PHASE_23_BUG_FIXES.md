# Phase 23 — Bug Fixing & Performance Improvements: Mealiva

**Application Name:** Mealiva  
**Phase:** Phase 23 — Bug Fixing

---

## 1. Fixes Applied

1. **Null-Safe Request Lookup (`RequestService`):**
   - Replaced `firstWhere(...)` in `acceptRequest` and `cancelRequest` with `_findById(...)` so stale or missing request IDs return safely instead of throwing `StateError`.
2. **Profile State Sync (`ProfilePage`):**
   - Added `didUpdateWidget` in `ProfilePage` so switching accounts updates form controllers, role, dietary tags, allergens, and theme state immediately.
3. **Startup Performance (`main.dart`):**
   - `AuthService`, `MealService`, `RequestService`, and `NotificationService` initialize concurrently via `Future.wait(...)` to minimize cold-start latency.
