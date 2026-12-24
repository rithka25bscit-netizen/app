-- Mealiva SQLite / SQL Database Schema (Phase 11)
-- Compatible with SQLite (sqflite) and standard SQL relational stores.

PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS users (
    id TEXT PRIMARY KEY,
    full_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    password_hash TEXT NOT NULL,
    area_label TEXT NOT NULL,
    dietary_preferences TEXT NOT NULL DEFAULT '[]', -- JSON array of dietary tags
    allergen_exclusions TEXT NOT NULL DEFAULT '[]', -- JSON array of allergens to avoid
    theme_mode TEXT NOT NULL DEFAULT 'system' CHECK (theme_mode IN ('system', 'light', 'dark')),
    created_at TEXT NOT NULL,
    updated_at TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS meal_listings (
    id TEXT PRIMARY KEY,
    donor_id TEXT NOT NULL,
    title TEXT NOT NULL,
    description TEXT NOT NULL,
    total_portions INTEGER NOT NULL CHECK (total_portions >= 1),
    remaining_portions INTEGER NOT NULL CHECK (remaining_portions >= 0 AND remaining_portions <= total_portions),
    dietary_tags TEXT NOT NULL DEFAULT '[]',        -- JSON array e.g. ["Veg", "Gluten-Free"]
    allergens TEXT NOT NULL DEFAULT '[]',           -- JSON array e.g. ["Dairy"]
    prepared_at TEXT NOT NULL,
    pickup_by TEXT NOT NULL,
    area_label TEXT NOT NULL,
    pickup_instructions TEXT NOT NULL,              -- Exposed only after request status = 'Accepted'
    status TEXT NOT NULL DEFAULT 'Available'
        CHECK (status IN ('Available', 'Claimed', 'Paused', 'Expired')),
    created_at TEXT NOT NULL,
    updated_at TEXT NOT NULL,
    FOREIGN KEY (donor_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS meal_requests (
    id TEXT PRIMARY KEY,
    meal_id TEXT NOT NULL,
    requester_id TEXT NOT NULL,
    portions_requested INTEGER NOT NULL CHECK (portions_requested >= 1),
    pickup_note TEXT NOT NULL DEFAULT '',
    status TEXT NOT NULL DEFAULT 'Pending'
        CHECK (status IN ('Pending', 'Accepted', 'Declined', 'Cancelled', 'Completed')),
    created_at TEXT NOT NULL,
    updated_at TEXT NOT NULL,
    FOREIGN KEY (meal_id) REFERENCES meal_listings(id) ON DELETE CASCADE,
    FOREIGN KEY (requester_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS meal_plan_entries (
    id TEXT PRIMARY KEY,
    user_id TEXT NOT NULL,
    plan_day TEXT NOT NULL,
    meal_slot TEXT NOT NULL CHECK (meal_slot IN ('Breakfast', 'Lunch', 'Dinner', 'Snack')),
    meal_title TEXT NOT NULL,
    description TEXT NOT NULL DEFAULT '',
    dietary_tags TEXT NOT NULL DEFAULT '[]',
    shared_listing_id TEXT,
    created_at TEXT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (shared_listing_id) REFERENCES meal_listings(id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS grocery_items (
    id TEXT PRIMARY KEY,
    user_id TEXT NOT NULL,
    category TEXT NOT NULL,
    item_name TEXT NOT NULL,
    is_checked INTEGER NOT NULL DEFAULT 0 CHECK (is_checked IN (0, 1)),
    created_at TEXT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Indexes for fast discovery, request inbox, and active-request uniqueness
CREATE INDEX IF NOT EXISTS idx_users_email ON users(email);
CREATE INDEX IF NOT EXISTS idx_meals_status_pickup ON meal_listings(status, pickup_by);
CREATE INDEX IF NOT EXISTS idx_meals_donor ON meal_listings(donor_id);
CREATE INDEX IF NOT EXISTS idx_requests_meal_status ON meal_requests(meal_id, status);
CREATE INDEX IF NOT EXISTS idx_requests_requester_status ON meal_requests(requester_id, status);

-- Prevent duplicate active (Pending or Accepted) requests by the same user for the same meal
CREATE UNIQUE INDEX IF NOT EXISTS idx_unique_active_request
    ON meal_requests(meal_id, requester_id)
    WHERE status IN ('Pending', 'Accepted');
