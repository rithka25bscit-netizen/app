# Phase 2 — Requirement Analysis: Mealiva

**Application Name:** Mealiva  
**Platform:** Cross-Platform Mobile & Web (Flutter — `Common-Template/Source-Code/`)  
**Phase:** Phase 2 — Requirement Analysis  
**Builds On:** [PHASE_1_PROJECT_PLANNING.md](PHASE_1_PROJECT_PLANNING.md)

---

## 1. Overview & User Needs Scope

Phase 2 analyzes the concrete user needs behind **Mealiva**, extending the Phase 1 meal-planning foundation into three core peer-to-peer and household workflows:

1. **Sharing Meals:** Enabling cooks and households with surplus food or planned extra portions to publish clear, safe, and time-bound meal listings.
2. **Finding Food:** Enabling seekers to discover, search, filter, and evaluate available meals by dietary preferences, allergens, portions, and pickup window.
3. **Managing Requests:** Giving both sharers and seekers a structured, transparent workflow to request portions, accept or decline requests, prevent overbooking, and track pickup completion.

---

## 2. Target Personas & Identified Needs

| Persona | Profile | Primary Pain Points | Key Needs in Mealiva |
|---|---|---|---|
| **Meal Sharer (Provider)** | Home cook, hostel/apartment resident, or meal-prepper with extra portions | Surplus cooked food goes to waste; coordinating via messy chat messages causes confusion | Fast meal posting, portion counter that updates automatically, clear approve/decline controls |
| **Food Seeker (Recipient)** | Student, busy professional, or neighbor looking for fresh meals | Hard to know what food is available nearby, whether it matches dietary/allergen needs, or if it is still available | Real-time availability list, dietary & allergen filters, clear pickup window, instant request status tracking |
| **Household Planner** | User organizing weekly recipes, prep, and shared leftovers | Disconnected planning vs. sharing leftover portions | Seamless link between planned meals/recipes and shareable meal listings |

---

## 3. User Stories & Acceptance Criteria

### A. Sharing Meals
- **US-01 — Post a Meal for Sharing:**  
  *As a Meal Sharer, I want to publish an available meal with title, description, portion count, dietary tags, allergen warnings, and pickup window so others can find and request it safely.*
  - **Acceptance Criteria:**
    - Required fields: meal title, available portions (`>= 1`), dietary tags, pickup window (start/end time), and general pickup area.
    - Optional fields: meal photo, prep notes, allergen disclosures (e.g., Nuts, Dairy, Gluten, Soy).
    - Published meal immediately appears in the "Find Food" feed with status `Available`.
- **US-02 — Manage My Shared Listings:**  
  *As a Meal Sharer, I want to edit portion counts, pause a listing, or mark a meal as `Claimed` / `Expired` so seekers do not request food that is no longer available.*
  - **Acceptance Criteria:**
    - Sharer can update remaining portions or close a listing at any time.
    - When `remainingPortions == 0`, status automatically switches to `Claimed` and new requests are blocked.

### B. Finding Food
- **US-03 — Browse & Search Available Meals:**  
  *As a Food Seeker, I want to browse available meals and search by dish name or ingredients so I can quickly find food I want.*
  - **Acceptance Criteria:**
    - Meal feed displays title, remaining portions, dietary badges, pickup window, and distance/area label.
    - Search filters listings dynamically by meal title, description, or tags.
- **US-04 — Filter by Dietary Needs & Allergens:**  
  *As a Food Seeker, I want to filter meals by dietary type (Vegetarian, Vegan, Halal, Gluten-Free, High-Protein) and exclude allergens so I only view safe options.*
  - **Acceptance Criteria:**
    - Multi-select dietary and allergen-exclusion filters apply immediately to the meal feed.
    - Empty-state message guides users to broaden filters when no listings match.
- **US-05 — Inspect Meal Details:**  
  *As a Food Seeker, I want to view full meal details (ingredients/notes, allergens, prepared time, pickup window, and sharer rating/info) before sending a request.*
  - **Acceptance Criteria:**
    - Allergen warnings and pickup time window are prominently highlighted on the detail screen.

### C. Managing Requests
- **US-06 — Request a Meal:**  
  *As a Food Seeker, I want to request 1 or more available portions with an optional pickup time/note so the sharer can review my request.*
  - **Acceptance Criteria:**
    - User cannot request more than `remainingPortions`.
    - Duplicate active requests for the same meal by the same user are prevented.
    - Request is created with initial status `Pending`.
- **US-07 — Review Incoming Requests (Sharer):**  
  *As a Meal Sharer, I want to view incoming requests for each shared meal and accept or decline them so I stay in control of who picks up the food.*
  - **Acceptance Criteria:**
    - Requests grouped per meal show requester name, requested portions, note, and timestamp.
    - Accepting a request transitions it to `Accepted` and decrements `remainingPortions` atomically.
    - If `remainingPortions` drops below any remaining pending request quantities, conflicting pending requests are auto-flagged or declined cleanly.
- **US-08 — Track Outgoing Requests & Pickup Completion:**  
  *As a Food Seeker and Sharer, I want to track request status (`Pending`, `Accepted`, `Declined`, `Cancelled`, `Completed`) and confirm pickup so both sides know when the handoff is done.*
  - **Acceptance Criteria:**
    - Seeker can cancel a `Pending` (or `Accepted`, restoring portions) request before pickup.
    - Sharer can mark an `Accepted` request as `Completed` once handed over.
    - Exact pickup instructions/location are revealed only after status becomes `Accepted`.

---

## 4. Consolidated Requirement Matrix

| ID | Area | Requirement | Priority |
|---|---|---|---|
| **RA-01** | Sharing Meals | Create, edit, pause, and close meal listings with portion tracking | Must Have |
| **RA-02** | Sharing Meals | Mandatory dietary tags, freshness/pickup window, and allergen notice on every listing | Must Have |
| **RA-03** | Sharing Meals | Automatic `Available` -> `Claimed` transition when remaining portions reach `0` | Must Have |
| **RA-04** | Finding Food | Browse feed of active `Available` meals sorted by freshness/relevance | Must Have |
| **RA-05** | Finding Food | Keyword search across dish titles, ingredients, and descriptions | Must Have |
| **RA-06** | Finding Food | Dietary preference & allergen-exclusion filters plus availability filter | Must Have |
| **RA-07** | Managing Requests | Submit portion requests with validation against `remainingPortions` | Must Have |
| **RA-08** | Managing Requests | Sharer inbox to `Accept` or `Decline` requests with atomic portion updates | Must Have |
| **RA-09** | Managing Requests | Seeker request tracker (`Pending`, `Accepted`, `Declined`, `Cancelled`, `Completed`) | Must Have |
| **RA-10** | Managing Requests | Cancellation flow that restores portions when an `Accepted` request is cancelled | Should Have |
| **RA-11** | Privacy & Safety | Reveal detailed pickup instructions only upon `Accepted` status | Must Have |
| **RA-12** | Planner Integration | Allow converting surplus planned meals (from Phase 1 planner) into a shared meal listing | Should Have |

---

## 5. Domain Data Model & Request Lifecycle

### Core Entities
- **`MealListing`**: `id`, `sharerId`, `title`, `description`, `totalPortions`, `remainingPortions`, `dietaryTags[]`, `allergens[]`, `preparedAt`, `pickupStart`, `pickupEnd`, `areaLabel`, `pickupInstructions`, `status` (`Available` | `Claimed` | `Paused` | `Expired`), `createdAt`
- **`MealRequest`**: `id`, `mealId`, `requesterId`, `portionsRequested`, `note`, `status` (`Pending` | `Accepted` | `Declined` | `Cancelled` | `Completed`), `createdAt`, `updatedAt`
- **`UserProfile`**: `id`, `displayName`, `dietaryPreferences[]`, `allergenExclusions[]`, `defaultArea`
- **`MealPlanEntry` (Phase 1 Link)**: `id`, `date`, `mealSlot`, `recipeId`, `servingsPlanned`, `sharedListingId?`

### Request State Transitions
```text
[Pending] --(Sharer Accepts)--> [Accepted] --(Handoff Done)--> [Completed]
    |                               |
    |--(Sharer Declines)--> [Declined]
    |--(Seeker Cancels)---> [Cancelled] (if from Accepted, restores portions)
```

---

## 6. Non-Functional & Safety Analysis

1. **Food Safety & Transparency:** Every listing must display preparation timestamp, pickup cutoff time, and explicit allergen tags before a user can submit a request.
2. **Concurrency & Portion Integrity:** Accepting a request must validate `remainingPortions >= portionsRequested` before updating state to prevent double-booking.
3. **Privacy Protection:** Public meal cards show only a general neighborhood/area label; exact pickup notes/directions are hidden until a request is `Accepted`.
4. **Offline-First & Demo Readiness:** Local persistence/repository abstraction must allow full browsing, posting, requesting, and state transitions offline in the Flutter app (with optional cloud sync later).
5. **Accessibility & Clarity:** Color-coded status badges (`Pending`, `Accepted`, `Claimed`, `Completed`) must also include clear text labels and Material 3 contrast compliance.

---

## 7. Next Phase Handoff (Phase 3)

Phase 3 (**User Research & Architecture / Design**) will validate user pain points around trust, food safety, and pickup coordination, refine screen flows (`Find Food`, `Share Meal`, `Requests`, `Meal Planner`), and finalize the Flutter architecture inside `Common-Template/Source-Code/`.
