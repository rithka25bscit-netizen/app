# Phase 5 — Feature Planning: Mealiva

**Application Name:** Mealiva  
**Platform:** Cross-Platform Mobile & Web (Flutter — `Common-Template/Source-Code/`)  
**Phase:** Phase 5 — Feature Planning  
**Builds On:** [PHASE_1_PROJECT_PLANNING.md](PHASE_1_PROJECT_PLANNING.md), [PHASE_2_REQUIREMENT_ANALYSIS.md](PHASE_2_REQUIREMENT_ANALYSIS.md), [PHASE_3_USER_RESEARCH.md](PHASE_3_USER_RESEARCH.md), [PHASE_4_TARGET_USERS.md](PHASE_4_TARGET_USERS.md)

---

## 1. Overview

Phase 5 defines and prioritizes the main functional features of **Mealiva** based on the purpose, requirements, community pain points, and target user groups (Food Donors, Food Receivers, and Community Members) established in Phases 1–4.

---

## 2. Core Feature Modules

### F1 — User Registration & Onboarding
Allows new Food Donors, Food Receivers, and Community Members to create an account and configure safety and dietary preferences upfront.

- **Key Capabilities:**
  - Sign-up form with full name, email (or phone), password (with confirmation & validation), and general neighborhood/area label.
  - Initial preference setup: dietary tags (e.g., Vegetarian, Vegan, Halal, Gluten-Free) and allergen exclusions (e.g., Nuts, Dairy, Gluten, Soy).
  - Unified account model allowing any registered member to donate meals, request meals, or use the meal planner without separate accounts.
  - Clear inline validation for invalid email format, weak passwords, or missing required fields.

---

### F2 — User Login & Session Management
Provides secure, friction-free authentication and session persistence so users stay signed in across app restarts.

- **Key Capabilities:**
  - Login screen with email/username and password, show/hide password toggle, and actionable error messages.
  - Persistent local session state (remembered login until explicit sign-out).
  - Quick navigation between **Login** and **Registration** screens.
  - Profile view & edit screen (update display name, area label, dietary preferences, allergen exclusions, and sign out).

---

### F3 — Meal Posting (Food Donor Workflow)
Enables Food Donors and Community Members to publish available meals in ~30 seconds with clear safety and pickup details.

- **Key Capabilities:**
  - **Fast Post Form:** Meal title, short description, available portions (`>= 1`), dietary category chips, explicit allergen tags, `Prepared At` timestamp, `Pickup By` deadline, general area label, and private pickup instructions.
  - **Listing Lifecycle Controls:** Edit portion counts, pause/unpause a listing, or close/delete a post.
  - **Automatic Sold-Out Guard:** Automatically transitions listing status from `Available` to `Claimed` when `remainingPortions` reaches `0`.
  - **Planner Shortcut:** One-tap option to share surplus portions from a planned weekly meal.

---

### F4 — Meal Discovery (Food Receiver Workflow)
Helps Food Receivers and Community Members quickly find fresh, safe, and compatible meals nearby.

- **Key Capabilities:**
  - **Available Meals Feed:** Card-based feed showing dish title, remaining portions, dietary badges, allergen warnings, pickup window, and general area label (excluding `Claimed`, `Paused`, or `Expired` listings by default).
  - **Keyword Search:** Instant filtering by dish name, description, or ingredients.
  - **Dietary & Allergen Filters:** Multi-select dietary chips and allergen-exclusion toggles so allergy-sensitive users only see safe meals.
  - **Meal Detail View:** Full breakdown of preparation time, pickup deadline, allergen disclosures, donor name, remaining portions, and the `Request Meal` action.

---

### F5 — Request & Pickup Management
Coordinates meal claims privately and prevents double-booking or missed pickups.

- **Key Capabilities:**
  - **Submit Request (Receiver):** Select portion count (`1` to `remainingPortions`), add an optional pickup arrival note, and prevent duplicate active requests for the same meal.
  - **Incoming Requests Inbox (Donor):** View requests per posted meal and tap `Accept` or `Decline`.
  - **Atomic Portion Tracking:** Accepting a request decrements `remainingPortions` immediately.
  - **Privacy-Preserving Pickup Reveal:** Detailed pickup instructions are revealed to the receiver only after status becomes `Accepted`.
  - **Status Tracking & Handoff:** Full lifecycle badges (`Pending`, `Accepted`, `Declined`, `Cancelled`, `Completed`), receiver cancellation (restoring portions if previously `Accepted`), and donor `Mark Completed` confirmation.

---

### F6 — Weekly Meal Planner, Recipes & Grocery List
Connects everyday household meal organization (Phase 1) with community sharing.

- **Key Capabilities:**
  - **Recipe Library:** Starter recipes plus custom recipe creation/editing.
  - **Weekly Meal Planner:** Assign recipes to days and meal slots (Breakfast, Lunch, Dinner, Snack).
  - **Smart Grocery List:** Aggregate ingredients from planned meals by store category with check-off and custom items.

---

### F7 — Safety, Trust & App Settings
Supports user confidence, accessibility, and clean daily usability.

- **Key Capabilities:**
  - Prominent freshness (`Prepared At` / `Pickup By`) and allergen warning banners.
  - Material 3 Light, Dark, and System theme support.
  - Offline-first local persistence across auth session, meal listings, requests, recipes, and planner state.

---

## 3. Feature Priority & Screen Map

| Feature ID | Feature Name | Target Users | Priority | Primary Screen(s) |
|---|---|---|---|---|
| **F1** | User Registration | All Users | Must Have (MVP) | `RegisterScreen` |
| **F2** | User Login & Profile | All Users | Must Have (MVP) | `LoginScreen`, `ProfileScreen` |
| **F3** | Meal Posting | Food Donors, Community Members | Must Have (MVP) | `ShareMealScreen`, `MyListingsScreen` |
| **F4** | Meal Discovery | Food Receivers, Community Members | Must Have (MVP) | `DiscoverFeedScreen`, `MealDetailScreen` |
| **F5** | Request Management | Food Donors, Food Receivers | Must Have (MVP) | `RequestsScreen` (`Incoming` / `Outgoing` tabs) |
| **F6** | Planner & Grocery List | Community Members | Should Have (v1.0) | `PlannerScreen`, `RecipesScreen`, `GroceryScreen` |
| **F7** | Safety & Theme Settings | All Users | Must Have (MVP) | `SettingsScreen` + shared UI badges |

### Primary App Navigation Flow
```text
[Auth Gate] ---> Login / Register
                    |
                    v
             [Main App Shell]
               |-- Discover (Find Food: search, dietary/allergen filters, details, request)
               |-- Share (Post Meal + manage my listings)
               |-- Requests (Incoming donor approvals + Outgoing receiver status)
               |-- Planner (Weekly meal plan, recipes, grocery list)
               |-- Profile (User info, dietary/allergen defaults, theme, logout)
```

---

## 4. Next Phase Handoff

With Registration, Login, Meal Posting, Meal Discovery, Request Management, and Planner features scoped and prioritized, the project is ready for **System Architecture / UI Design & Flutter Implementation** inside `Common-Template/Source-Code/`.
