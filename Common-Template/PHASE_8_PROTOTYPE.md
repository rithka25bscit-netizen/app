# Phase 8 — Prototype Development: Mealiva

**Application Name:** Mealiva  
**Prototype Artifact:** [prototype/index.html](prototype/index.html)  
**Phase:** Phase 8 — Prototype Development (Clickable Interactive Prototype)  
**Builds On:** [PHASE_5_FEATURE_PLANNING.md](PHASE_5_FEATURE_PLANNING.md), [PHASE_6_UI_UX_DESIGN.md](PHASE_6_UI_UX_DESIGN.md), [PHASE_7_WIREFRAMES.md](PHASE_7_WIREFRAMES.md)

---

## 1. Purpose of the Prototype

Phase 8 delivers a **clickable, zero-dependency interactive prototype** ([prototype/index.html](prototype/index.html)) so stakeholders and users can test every screen transition and navigation flow before final Flutter implementation in `Common-Template/Source-Code/`.

*(Note: Flutter/Dart is not currently installed on `PATH` in this environment, so a standalone HTML/CSS/JS mobile-frame prototype lets anyone click through the full app immediately in any browser.)*

---

## 2. Implemented Clickable Screens & Flows

| Screen ID | Screen / Flow | Interactive Capabilities Implemented |
|---|---|---|
| **S1** | `LoginScreen` | Form validation, sign-in transition into main app shell, link to registration |
| **S2** | `RegisterScreen` | Account creation, neighborhood area entry, dietary & allergen chip selection |
| **S3** | `DiscoverFeedScreen` | Live keyword search, dietary + `Allergen-Safe` filtering, clickable meal cards |
| **S4** | `MealDetailScreen` | Freshness & allergen inspection, portion stepper (`- / +`), optional pickup note, `Request Meal` submission |
| **S5** | `ShareMealScreen` / `MyListingsScreen` | 30-second meal posting form (`Publish Meal` updates `Discover` live) + `Pause`, `Resume`, `Close` controls |
| **S6** | `RequestsScreen` | `Incoming` donor `Accept` / `Decline` / `Mark Completed` (updates remaining portions live) and `Outgoing` receiver `Cancel` + unlocked pickup instructions |
| **S7** | `PlannerScreen` | Weekly meal slots with one-tap `Share Surplus` shortcut, recipes list, and checkable grocery list |
| **S8** | `ProfileScreen` | Editable dietary/allergen preferences, working Light/Dark Material 3 theme toggle, and Sign Out |

---

## 3. How to Open & Test Navigation

Open [prototype/index.html](prototype/index.html) directly in Chrome, Edge, or any browser:

1. **Test Auth:** Click **Sign In** on `S1: Login` (or click **Create Account** to test `S2: Register`).
2. **Test Meal Discovery & Requesting:** Search or filter on `S3: Discover`, tap a meal card to open `S4: Meal Detail`, adjust portions, and click **Request Meal** (navigates to `S6: Requests`).
3. **Test Meal Posting:** Open **Share** (`S5`), post a new meal, switch to **My Posts**, or verify it appears in **Discover**.
4. **Test Donor Approval & Privacy:** Open **Requests -> Incoming**, click **Accept** on Rohan's request, and check how remaining portions decrement and pickup info unlocks on **Outgoing**.
5. **Test Planner Integration & Theme:** Open **Planner** (`S7`) and click **Share Surplus**, then open **Profile** (`S8`) to toggle Light/Dark mode or edit allergen exclusions.
