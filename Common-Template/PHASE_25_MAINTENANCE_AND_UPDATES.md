# Phase 25 — Maintenance & Updates: Mealiva

**Application Name:** Mealiva  
**Phase:** Phase 25 — Maintenance and Updates

---

## 1. Ongoing Maintenance Plan

1. **Dependency & SDK Hygiene:**
   - Run `flutter pub outdated` and `flutter pub upgrade` monthly inside `Common-Template/Source-Code/`.
   - Re-run `flutter analyze` and `flutter test` after every dependency or SDK update.
2. **Backend & Database Maintenance:**
   - Back up `Common-Template/backend/mealiva.db` regularly and keep `Common-Template/database/schema.sql` versioned for any schema migrations.
3. **Changelog & Audit Trail:**
   - Continue recording every feature, bug fix, and maintenance update in `Common-Template/CHANGELOG.md` via `update_changelog.py`.

---

## 2. Planned Feature Updates (v1.1+)

- **Cloud Sync & Push Notifications:** Connect `BackendClient` / repositories to Firebase (`Auth`, `Firestore`, `FCM`) for real-time multi-device updates.
- **Meal Photos:** Allow donors to attach dish photos to listings.
- **Community Ratings & Trust Badges:** Post-completion feedback between donors and receivers.
- **Expiry Auto-Cleanup:** Scheduled job to mark past-deadline meals as `Expired` automatically.
