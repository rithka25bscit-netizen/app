# Phase 11 — Database Design: Mealiva

**Application Name:** Mealiva  
**Schema File:** [database/schema.sql](database/schema.sql)  
**Phase:** Phase 11 — Database Design  
**Builds On:** [PHASE_2_REQUIREMENT_ANALYSIS.md](PHASE_2_REQUIREMENT_ANALYSIS.md), [PHASE_9_TECHNOLOGY_SELECTION.md](PHASE_9_TECHNOLOGY_SELECTION.md), [PHASE_10_DEV_ENVIRONMENT_SETUP.md](PHASE_10_DEV_ENVIRONMENT_SETUP.md)

---

## 1. Overview & Storage Strategy

Phase 11 defines the relational database schema for **Mealiva** to reliably store:
1. **User Details (`users`)** — account identity, hashed credentials, neighborhood area, dietary preferences, allergen exclusions, and theme settings.
2. **Meal Information (`meal_listings`)** — dish metadata, total/remaining portion counters, dietary tags, allergen warnings, freshness timestamps, pickup window, and privacy-protected pickup instructions.
3. **Sharing Requests (`meal_requests`)** — requester claims, portion counts, pickup notes, and lifecycle state transitions (`Pending`, `Accepted`, `Declined`, `Cancelled`, `Completed`).
4. **Planner & Grocery Support (`meal_plan_entries`, `grocery_items`)** — Phase 1 meal-planning records linked optionally to shared listings.

The schema targets **SQLite (`sqflite`)** for offline-first mobile storage and maps 1-to-1 to JSON repositories (`shared_preferences`) on Web or Cloud Firestore collections in future phases.

---

## 2. Entity-Relationship Diagram

```mermaid
erDiagram
    USERS ||--o{ MEAL_LISTINGS : "posts (donor_id)"
    USERS ||--o{ MEAL_REQUESTS : "submits (requester_id)"
    MEAL_LISTINGS ||--o{ MEAL_REQUESTS : "receives (meal_id)"
    USERS ||--o{ MEAL_PLAN_ENTRIES : "plans (user_id)"
    MEAL_LISTINGS |o--o{ MEAL_PLAN_ENTRIES : "links (shared_listing_id)"
    USERS ||--o{ GROCERY_ITEMS : "owns (user_id)"

    USERS {
        TEXT id PK
        TEXT full_name
        TEXT email UK
        TEXT password_hash
        TEXT area_label
        TEXT dietary_preferences
        TEXT allergen_exclusions
        TEXT theme_mode
        TEXT created_at
        TEXT updated_at
    }

    MEAL_LISTINGS {
        TEXT id PK
        TEXT donor_id FK
        TEXT title
        TEXT description
        INTEGER total_portions
        INTEGER remaining_portions
        TEXT dietary_tags
        TEXT allergens
        TEXT prepared_at
        TEXT pickup_by
        TEXT area_label
        TEXT pickup_instructions
        TEXT status
        TEXT created_at
        TEXT updated_at
    }

    MEAL_REQUESTS {
        TEXT id PK
        TEXT meal_id FK
        TEXT requester_id FK
        INTEGER portions_requested
        TEXT pickup_note
        TEXT status
        TEXT created_at
        TEXT updated_at
    }

    MEAL_PLAN_ENTRIES {
        TEXT id PK
        TEXT user_id FK
        TEXT plan_day
        TEXT meal_slot
        TEXT meal_title
        TEXT description
        TEXT dietary_tags
        TEXT shared_listing_id FK
        TEXT created_at
    }

    GROCERY_ITEMS {
        TEXT id PK
        TEXT user_id FK
        TEXT category
        TEXT item_name
        INTEGER is_checked
        TEXT created_at
    }
```

---

## 3. Table Specifications

### 3.1 `users` (User Details)
| Column | Type | Constraints | Purpose |
|---|---|---|---|
| `id` | `TEXT` | `PRIMARY KEY` | Unique user UUID |
| `full_name` | `TEXT` | `NOT NULL` | Display name shown on listings and requests |
| `email` | `TEXT` | `NOT NULL, UNIQUE` | Login identifier |
| `password_hash` | `TEXT` | `NOT NULL` | SHA-256 hashed password (never plaintext) |
| `area_label` | `TEXT` | `NOT NULL` | General neighborhood/campus area |
| `dietary_preferences` | `TEXT` | `NOT NULL DEFAULT '[]'` | JSON list (e.g., `["Veg", "Gluten-Free"]`) |
| `allergen_exclusions` | `TEXT` | `NOT NULL DEFAULT '[]'` | JSON list used by `Allergen-Safe` discovery filter |
| `theme_mode` | `TEXT` | `CHECK IN ('system','light','dark')` | Material 3 appearance preference |
| `created_at` / `updated_at` | `TEXT` | `NOT NULL` | ISO-8601 timestamps |

### 3.2 `meal_listings` (Meal Information)
| Column | Type | Constraints | Purpose |
|---|---|---|---|
| `id` | `TEXT` | `PRIMARY KEY` | Unique meal listing UUID |
| `donor_id` | `TEXT` | `NOT NULL, FK -> users(id)` | Food Donor who posted the meal |
| `title` / `description` | `TEXT` | `NOT NULL` | Dish name, ingredients, and prep notes |
| `total_portions` | `INTEGER` | `CHECK (total_portions >= 1)` | Initial portion count |
| `remaining_portions` | `INTEGER` | `CHECK (0 <= remaining <= total)` | Live available portions |
| `dietary_tags` | `TEXT` | `NOT NULL DEFAULT '[]'` | JSON dietary tags |
| `allergens` | `TEXT` | `NOT NULL DEFAULT '[]'` | JSON mandatory allergen list |
| `prepared_at` / `pickup_by` | `TEXT` | `NOT NULL` | Freshness & pickup deadline timestamps |
| `area_label` | `TEXT` | `NOT NULL` | Publicly visible general area |
| `pickup_instructions` | `TEXT` | `NOT NULL` | Private details revealed only when request is `Accepted` |
| `status` | `TEXT` | `CHECK IN ('Available','Claimed','Paused','Expired')` | Listing availability state |

### 3.3 `meal_requests` (Sharing Requests)
| Column | Type | Constraints | Purpose |
|---|---|---|---|
| `id` | `TEXT` | `PRIMARY KEY` | Unique request UUID |
| `meal_id` | `TEXT` | `NOT NULL, FK -> meal_listings(id)` | Target meal listing |
| `requester_id` | `TEXT` | `NOT NULL, FK -> users(id)` | Food Receiver submitting the claim |
| `portions_requested` | `INTEGER` | `CHECK (portions_requested >= 1)` | Claimed portion count |
| `pickup_note` | `TEXT` | `NOT NULL DEFAULT ''` | Optional arrival message |
| `status` | `TEXT` | `CHECK IN ('Pending','Accepted','Declined','Cancelled','Completed')` | Request lifecycle status |
| `created_at` / `updated_at` | `TEXT` | `NOT NULL` | ISO-8601 timestamps |

---

## 4. Integrity, Indexes & Transactional Rules

1. **Duplicate Request Prevention:** Partial unique index `idx_unique_active_request` on `meal_requests(meal_id, requester_id) WHERE status IN ('Pending', 'Accepted')` prevents a user from submitting duplicate active claims for the same meal.
2. **Atomic Request Acceptance (Transaction):**
   - Verify `meal_listings.status = 'Available'` and `remaining_portions >= portions_requested`.
   - Decrement `remaining_portions = remaining_portions - portions_requested`.
   - If `remaining_portions == 0`, set `meal_listings.status = 'Claimed'`.
   - Update `meal_requests.status = 'Accepted'`.
3. **Atomic Cancellation Restore (Transaction):**
   - If cancelling an `Accepted` request, increment `remaining_portions = remaining_portions + portions_requested` and restore `meal_listings.status = 'Available'` if it was `'Claimed'`.
4. **Privacy Query Rule:** Discovery feed queries select `area_label` and omit `pickup_instructions`; `pickup_instructions` is returned only when joined with a `meal_requests` row where `requester_id = :currentUserId AND status = 'Accepted'`.

---

## 5. Next Phase Handoff (Phase 12)

Phase 12 (**User Registration**) will implement user registration and credential storage against this `users` schema inside the Mealiva application.
