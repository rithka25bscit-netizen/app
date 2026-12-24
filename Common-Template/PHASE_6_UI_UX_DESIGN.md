# Phase 6 — UI/UX Design: Mealiva

**Application Name:** Mealiva  
**Platform:** Cross-Platform Mobile & Web (Flutter Material 3 — `Common-Template/Source-Code/`)  
**Phase:** Phase 6 — UI/UX Design  
**Builds On:** [PHASE_1_PROJECT_PLANNING.md](PHASE_1_PROJECT_PLANNING.md), [PHASE_2_REQUIREMENT_ANALYSIS.md](PHASE_2_REQUIREMENT_ANALYSIS.md), [PHASE_3_USER_RESEARCH.md](PHASE_3_USER_RESEARCH.md), [PHASE_4_TARGET_USERS.md](PHASE_4_TARGET_USERS.md), [PHASE_5_FEATURE_PLANNING.md](PHASE_5_FEATURE_PLANNING.md)

---

## 1. Design Philosophy & UX Principles

Mealiva's interface is designed around **Material 3** (`useMaterial3: true`) with full **Light** and **Dark** theme support, combining warm, appetizing food aesthetics with high-trust functional clarity.

1. **Trust & Safety First:** Freshness timestamps (`Prepared At`, `Pickup By`) and allergen warnings are always visible without digging through menus.
2. **Dignity & Privacy by Default:** Neutral community phrasing and private 1-to-1 request cards prevent social stigma; exact pickup instructions appear only after a request is `Accepted`.
3. **30-Second Posting Flow:** Donors use tap-friendly chips (portions, dietary tags, allergens, preset pickup windows) instead of long forms.
4. **Glanceable Status & Zero Ambiguity:** Every meal and request carries a clear color + text status badge (`Available`, `Pending`, `Accepted`, `Claimed`, `Completed`).
5. **Accessible & Responsive:** Minimum `48x48 dp` tap targets, strong contrast in Light and Dark themes, and responsive layout across Android phones and Chrome Web.

---

## 2. Visual Design System

### Color Palette (Light & Dark Modes)
| Token / Role | Light Mode | Dark Mode | Usage |
|---|---|---|---|
| **Primary (Fresh Leaf Green)** | `#2E7D32` | `#81C784` | Primary CTAs (`Request Meal`, `Publish Meal`), active nav icon, `Available` highlights |
| **Secondary (Warm Terracotta)** | `#D84315` | `#FFAB91` | Appetite accents, portion badges, featured tags |
| **Background / Surface** | `#FAFDF9` / `#FFFFFF` | `#111411` / `#191D19` | Clean canvas & elevated tonal meal cards |
| **Surface Variant** | `#EEF3EC` | `#232A23` | Filter chip containers, search bar, input fields |
| **Allergen Warning Container** | `#FFF3E0` (text `#BF360C`) | `#3E2723` (text `#FFCC80`) | Mandatory allergen disclosure banner |
| **Status: Pending** | `#F57C00` | `#FFB74D` | Pending request pill & waiting states |
| **Status: Accepted** | `#0277BD` | `#4FC3F7` | Accepted request badge & revealed pickup box |
| **Status: Completed / Claimed** | `#546E7A` | `#90A4AE` | Completed handoffs & zero-portion listings |

### Typography & Spacing
- **Typography Scale:** Material 3 type ramp — bold `HeadlineSmall` (`24 sp`) for screen headers, `TitleMedium` (`16 sp`) for meal card titles, `BodyMedium` (`14 sp`) for descriptions/notes, and `LabelMedium` (`12 sp`) for dietary chips and status badges.
- **Grid & Radii:** `16 dp` outer screen padding, `12 dp` gap between cards, `16 dp` rounded corners on cards/sheets, `12 dp` corners on inputs/buttons, and `20 dp` pill chips.

---

## 3. Navigation & Information Architecture

```text
[Auth Flow]
  |-- LoginScreen  <-->  RegisterScreen (Account + Dietary/Allergen Onboarding)
         |
         v
[Main NavigationBar Shell (5 Tabs)]
  |-- 1. Discover   -> Meal Feed, Search, Filters -> MealDetailScreen -> Request Bottom Sheet
  |-- 2. Share      -> ShareMealScreen (Post) / MyListingsScreen (Manage & Close)
  |-- 3. Requests   -> Segmented Tabs: Incoming (Donor Accept/Decline) | Outgoing (Receiver Status)
  |-- 4. Planner    -> Weekly Meal Plan | Recipes | Smart Grocery Checklist
  |-- 5. Profile    -> User Info, Dietary/Allergen Defaults, Theme (Light/Dark/System), Logout
```

---

## 4. Key Screen Blueprints

### 4.1 Login & Registration Screens
- **Layout:** Centered single-column card/form (`maxWidth: 460 dp` for Web responsiveness) with Mealiva logo header.
- **Registration (`RegisterScreen`):** Name, Email, Password, Area/Neighborhood label, plus optional tap-to-select **Dietary Preferences** and **Allergen Exclusions** chips.
- **UX Details:** Password visibility toggle, inline validation feedback, and single-tap switch between Login and Register.

### 4.2 Discover (Find Food) & Meal Detail Screens
- **Top Bar:** Search input (`"Search dish, ingredient, or area..."`) + horizontal scrollable filter chips (`All`, `Veg`, `Vegan`, `Halal`, `Gluten-Free`, `Allergen-Safe`).
- **Meal Card Layout:**
  - Header row: Dish title + right-aligned portion badge (`"2 portions left"`).
  - Metadata row: General `areaLabel` + `Pickup by HH:MM` + `Prepared Xh ago`.
  - Tag row: Dietary chips + compact allergen notice (`Contains: Dairy` or `No listed allergens`).
- **Meal Detail Screen (`MealDetailScreen`):**
  - Hero summary card, freshness & pickup window card, highlighted **Allergen & Ingredients** notice, Donor display name, and a pinned bottom action bar with portion selector (`- 1 +`) and **`Request Meal`** button.

### 4.3 Share Meal & My Listings Screens
- **Share Meal Form:**
  - Dish Title & Short Description.
  - Portion Stepper (`1`, `2`, `3`, `4+`).
  - Quick-select Dietary Chips & Allergen Chips.
  - Freshness & Pickup Window selector (`Prepared: Now / 1h ago`, `Pickup Window: +2h / Evening`).
  - Public `Area Label` (e.g., `"Block B / North Campus"`) + Private `Pickup Instructions` (shown only after acceptance).
- **My Listings View:** List of donor's own posts with remaining portions, `Pause / Resume`, `Edit`, and `Close` actions.

### 4.4 Requests Screen (Donor & Receiver Coordination)
- **Segmented Control:** `Incoming` (for your shared meals) and `Outgoing` (meals you requested).
- **Incoming Card (Donor):** Shows requester name, portions requested, arrival note, and prominent **`Accept`** / **`Decline`** buttons; once accepted, transitions to **`Mark Completed`**.
- **Outgoing Card (Receiver):** Shows meal title, portion count, status badge (`Pending`, `Accepted`, `Declined`, `Cancelled`, `Completed`), **`Cancel Request`** action, and an unlocked **Pickup Instructions** panel when `Accepted`.

### 4.5 Planner & Profile Screens
- **Planner:** Tabbed/segmented view for `Weekly Plan` (7-day meal slots with `"Share Surplus"` shortcut), `Recipes`, and `Grocery List` (checkable items grouped by aisle).
- **Profile:** Displays user name, area, saved dietary/allergen chips, Material 3 `Light / Dark / System` theme selector, and `Sign Out`.

---

## 5. UX States, Feedback & Accessibility

- **Empty States:** Friendly icon + clear explanation + recovery action (e.g., *"No meals match your allergen filters"* -> `Clear Filters` button; *"No incoming requests yet"* -> `Share a Meal` shortcut).
- **Feedback:** Immediate `SnackBar` confirmations on login, meal publish, request submission, acceptance, and cancellation; confirmation dialog before closing a listing with accepted pickups.
- **Color-Blind Safe Badges:** Every status badge pairs color with an icon and explicit text label (`Pending`, `Accepted`, `Claimed`, `Completed`).
- **Responsive Shell:** Uses `NavigationBar` on narrow mobile screens and adapts cleanly with constrained content width (`<= 720 dp`) on Chrome Web.

---

## 6. Next Phase Handoff

With the Material 3 visual design system, screen blueprints, navigation architecture, and UX guardrails defined, the project is ready for **Application Architecture & Flutter Implementation** inside `Common-Template/Source-Code/`.
