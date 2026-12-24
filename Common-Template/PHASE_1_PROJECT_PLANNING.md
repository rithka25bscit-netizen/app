# Phase 1 — Project Planning: Mealiva

**Application Name:** Mealiva  
**Platform:** Cross-Platform Mobile & Web (Flutter — `Common-Template/Source-Code/`)  
**Phase:** Phase 1 — Project Planning (Purpose, Goals, and Requirements)  
**Target Repository:** `https://github.com/rithka25bscit-netizen/app.git`

---

## 1. Purpose

**Mealiva** is an offline-first meal planning, recipe organization, weekly prep, and smart grocery list application designed to make everyday home cooking simple, structured, and waste-free.

Many individuals and households struggle with daily decision fatigue ("what should I cook today?"), scattered recipes across notes and bookmarks, forgotten ingredients at the grocery store, and wasted groceries from uncoordinated shopping. Mealiva solves these problems in a single streamlined workspace by connecting **saved recipes**, **weekly meal schedules**, **meal prep checklists**, and **auto-generated grocery lists**.

### Target Users
- **Students & Solo Cooks:** Looking for quick, budget-friendly weekly meal plans and simple grocery checklists.
- **Busy Professionals:** Planning batch prep for the workweek to save cooking time on weekdays.
- **Families & Households:** Coordinating breakfasts, lunches, dinners, and snacks with adjustable serving sizes and dietary filters.

---

## 2. Goals & Success Criteria

### Core Goals
1. **Eliminate Daily Meal Decision Fatigue:** Allow users to plan an entire week of meals in minutes using saved or custom recipes.
2. **Automate Grocery Preparation:** Convert planned meals into a consolidated, store-section-categorized grocery list with merged ingredient quantities.
3. **Support Batch Meal Prep:** Provide clear preparation checklists and serving-size scaling so users can prep ingredients ahead of time.
4. **Deliver Offline-First Reliability:** Ensure all core features (browsing saved recipes, editing weekly plans, checking off groceries) work smoothly without an active internet connection.
5. **Maintain High Visual & Engineering Quality:** Build a clean Material 3 UI (light and dark themes) backed by automated static analysis, tests, and reproducible Android/Web builds.

### Measurable Success Criteria
- **Planning Speed:** A user can assign recipes across a 7-day plan and generate a grocery list in under 2 minutes.
- **Offline Availability:** 100% of core CRUD workflows (recipes, meal plans, grocery items, preferences) persist locally across app restarts.
- **Code Quality:** `flutter analyze` passes with 0 errors and `flutter test` passes all unit and widget tests.
- **Deliverables:** Validated Flutter Web preview and release Android artifacts (`.apk` and `.aab`) generated cleanly from `Common-Template/Source-Code/`.

---

## 3. Scope

### In Scope (v1.0)
- Built-in starter recipe catalog plus custom user-created recipes.
- Interactive weekly meal planner organized by day and meal slot (Breakfast, Lunch, Dinner, Snack).
- Automatic grocery list generation from the active weekly plan, plus manual grocery items.
- Meal prep checklist and serving-count scaling.
- Search, dietary tag filtering, and favorite recipe bookmarking.
- Local offline-first data persistence and Material 3 Light/Dark theming.

### Out of Scope (v1.0)
- Online payment processing or restaurant food delivery logistics.
- Real-time multi-user cloud sync or live chat.
- Third-party supermarket checkout integration.

---

## 4. Functional Requirements

| ID | Requirement | Description | Priority |
|---|---|---|---|
| **FR-01** | **Recipe Catalog & Custom Recipes** | Users can browse starter recipes, view ingredients, prep/cook time, servings, and step-by-step instructions, and create, edit, or delete custom recipes. | Must Have |
| **FR-02** | **Search & Dietary Filtering** | Users can search recipes by title or ingredient and filter by category/dietary tags (e.g., Vegetarian, Vegan, High-Protein, Quick < 30 min, Gluten-Free). | Must Have |
| **FR-03** | **Weekly Meal Planner** | Users can assign recipes to specific days of the week and meal slots (Breakfast, Lunch, Dinner, Snack), swap/remove meals, and clear or duplicate a day/week. | Must Have |
| **FR-04** | **Smart Grocery List Generation** | The app automatically aggregates ingredients from scheduled meals in the weekly plan, merges matching items, groups items by store category (Produce, Dairy, Pantry, Spices, etc.), and lets users check off or add custom items. | Must Have |
| **FR-05** | **Meal Prep & Serving Scaler** | Users can scale recipe ingredient quantities by serving count and track prep steps via an interactive checklist. | Should Have |
| **FR-06** | **Favorites & Quick Reuse** | Users can bookmark favorite recipes and quickly add them to any meal slot in the planner. | Should Have |
| **FR-07** | **Local Data Persistence** | All user recipes, weekly plans, grocery list states, and preferences persist locally on the device without requiring login. | Must Have |
| **FR-08** | **Settings & Preferences** | Users can set default household servings, dietary preferences, and theme mode (System / Light / Dark). | Should Have |

---

## 5. Non-Functional Requirements

| ID | Category | Requirement |
|---|---|---|
| **NFR-01** | **Performance** | App startup completes within ~2 seconds on target devices; screen transitions and local storage updates run smoothly at 60 fps. |
| **NFR-02** | **Offline-First** | All core features operate without network access; no mandatory account sign-up blocks entry to the app. |
| **NFR-03** | **Usability & Accessibility** | Follows Material 3 guidelines with clear visual hierarchy, readable typography, Light/Dark mode contrast compliance, and minimum 48x48 dp touch targets. |
| **NFR-04** | **Portability** | Built in Flutter targeting Android (APK/AAB) as primary mobile release and Chrome Web for quick verification. |
| **NFR-05** | **Maintainability** | Modular feature-based directory structure inside `Source-Code/lib/` with clean separation of models, persistence/services, state management, and UI widgets. |
| **NFR-06** | **Verification & Quality** | Every milestone is verified via `flutter analyze`, `flutter test`, visual screenshot inspection, and documented commit-progression entries in `CHANGELOG.md`. |
| **NFR-07** | **Privacy & Security** | User meal plans and lists stay private on-device; no credentials, API keys, or `android/local.properties` are committed to Git. |

---

## 6. Technical & Repository Alignment

- **Flutter Workspace:** `Common-Template/Source-Code/`
- **Planning & Documentation:** `Common-Template/PHASE_1_PROJECT_PLANNING.md`, `Common-Template/CHANGELOG.md`
- **Visual Verification:** `Common-Template/assets/screenshots/`
- **Release Output:** `Common-Template/apk/`
- **Commit Workflow:** Primary feature/doc commit followed by `docs(changelog): record progression for <hash>` via `Common-Template/setup/.agents/skills/commit-progression-changelog-builder/`

---

## 7. Project Phase Roadmap

1. **Phase 1 — Project Planning (Current):** Define application purpose, goals, scope, and functional/non-functional requirements.
2. **Phase 2 — Requirement Analysis & Architecture:** Refine user stories, data models (Recipe, Ingredient, MealSlot, GroceryItem, UserPreferences), screen map, and persistence strategy.
3. **Phase 3 — UI/UX Design & Project Scaffolding:** Initialize Flutter project in `Common-Template/Source-Code/`, configure Material 3 themes, and build navigation skeleton.
4. **Phase 4 — Feature Implementation & Testing:** Implement Recipes, Weekly Planner, Grocery List, Meal Prep, and Settings with unit/widget tests and screenshots.
5. **Phase 5 — Release Packaging & Final Verification:** Run final `flutter analyze` and `flutter test`, build release `.apk` and `.aab`, and verify repository deliverables.
