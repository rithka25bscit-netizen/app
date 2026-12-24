# Phase 7 — Wireframe Creation: Mealiva

**Application Name:** Mealiva  
**Platform:** Cross-Platform Mobile & Web (Flutter Material 3 — `Common-Template/Source-Code/`)  
**Phase:** Phase 7 — Wireframe Creation  
**Builds On:** [PHASE_5_FEATURE_PLANNING.md](PHASE_5_FEATURE_PLANNING.md), [PHASE_6_UI_UX_DESIGN.md](PHASE_6_UI_UX_DESIGN.md)

---

## 1. Screen Inventory

| # | Screen Name | Primary Purpose | Accessible From |
|---|---|---|---|
| **S1** | `LoginScreen` | Authenticate existing users | App launch (unauthenticated) |
| **S2** | `RegisterScreen` | Create account + set dietary/allergen defaults | Link on `LoginScreen` |
| **S3** | `DiscoverFeedScreen` | Browse, search, and filter available meals | Bottom Nav Tab 1 (`Discover`) |
| **S4** | `MealDetailScreen` | Inspect meal safety/allergen details & request portions | Tapping any card in `Discover` |
| **S5** | `ShareMealScreen` / `MyListingsScreen` | Post surplus meals in ~30s & manage active listings | Bottom Nav Tab 2 (`Share`) |
| **S6** | `RequestsScreen` | Manage Incoming donor approvals & Outgoing requests | Bottom Nav Tab 3 (`Requests`) |
| **S7** | `PlannerScreen` | Weekly meal slots, starter/custom recipes & grocery list | Bottom Nav Tab 4 (`Planner`) |
| **S8** | `ProfileScreen` | Edit profile, dietary preferences, theme mode & sign out | Bottom Nav Tab 5 (`Profile`) |

---

## 2. Screen Wireframes

### S1. Login Screen (`LoginScreen`)
```text
+---------------------------------------+
|             [ Mealiva Logo ]          |
|           Welcome to Mealiva          |
|    Share meals. Find food. Zero waste.|
|                                       |
|  Email                                |
|  +---------------------------------+  |
|  | name@example.com                |  |
|  +---------------------------------+  |
|                                       |
|  Password                             |
|  +---------------------------------+  |
|  | ••••••••••••               [eye]|  |
|  +---------------------------------+  |
|                                       |
|  [             Sign In             ]  |
|                                       |
|     Don't have an account? Register   |
+---------------------------------------+
```

---

### S2. Registration Screen (`RegisterScreen`)
```text
+---------------------------------------+
| <-  Create Account                    |
|---------------------------------------|
|  Full Name                            |
|  [_________________________________]  |
|  Email                                |
|  [_________________________________]  |
|  Password                             |
|  [_____________________________[eye]] |
|  Neighborhood / Area Label            |
|  [ e.g., North Campus / Block B    ]  |
|                                       |
|  Dietary Preferences (optional)       |
|  [Veg] [Vegan] [Halal] [Gluten-Free]  |
|                                       |
|  Allergens to Avoid (optional)        |
|  [Nuts] [Dairy] [Gluten] [Soy]        |
|                                       |
|  [         Create Account          ]  |
|      Already registered? Sign In      |
+---------------------------------------+
```

---

### S3. Discover / Find Food Screen (`DiscoverFeedScreen`)
```text
+---------------------------------------+
| Discover Meals              [Filters] |
| +-----------------------------------+ |
| | (Q) Search dish, ingredient, area | |
| +-----------------------------------+ |
| [All] [Veg] [Vegan] [Allergen-Safe]   |
|---------------------------------------|
| +-----------------------------------+ |
| | Vegetable Pulao     [2 left]      | |
| | North Campus  •  Pickup by 8:30 PM| |
| | Prepared 1h ago                   | |
| | [Veg] [Dairy-Free]  Allergen: None| |
| +-----------------------------------+ |
|                                       |
| +-----------------------------------+ |
| | Homemade Pasta      [1 left]      | |
| | Block B       •  Pickup by 9:00 PM| |
| | Prepared 45m ago                  | |
| | [Veg]   (!) Contains: Dairy,Gluten| |
| +-----------------------------------+ |
|---------------------------------------|
| [Discover] [Share] [Requests] [Plan] [Me]
+---------------------------------------+
```

---

### S4. Meal Detail & Request Screen (`MealDetailScreen`)
```text
+---------------------------------------+
| <-  Meal Details               [Save] |
|---------------------------------------|
| Vegetable Pulao              [Available]|
| Shared by Ananya  •  North Campus     |
|                                       |
| +-----------------------------------+ |
| | Portions Left: 2                  | |
| | Prepared: Today, 6:30 PM          | |
| | Pickup Window: 7:00 PM - 8:30 PM  | |
| +-----------------------------------+ |
|                                       |
| +-----------------------------------+ |
| | (!) Allergen & Dietary Info       | |
| | Tags: Vegetarian, Dairy-Free      | |
| | Allergens: None listed            | |
| +-----------------------------------+ |
|                                       |
| Description / Ingredients             |
| Freshly cooked basmati rice with      |
| mixed vegetables and mild spices.     |
|                                       |
| Pickup Note (optional)                |
| [ Arriving around 7:45 PM          ]  |
|---------------------------------------|
| Portions: [-] 1 [+]  [ Request Meal ] |
+---------------------------------------+
```

---

### S5. Share Meal & My Listings (`ShareMealScreen` / `MyListingsScreen`)
```text
+---------------------------------------+
| Share          [ Post Meal | My Posts]|
|---------------------------------------|
| Dish Title                            |
| [ Homemade Dal & Rice              ]  |
| Description / Ingredients             |
| [ Freshly cooked lentil curry...   ]  |
|                                       |
| Portions Available:   [-]  3  [+]     |
|                                       |
| Dietary Tags                          |
| [Veg] [Vegan] [Halal] [Gluten-Free]   |
| Allergens Present                     |
| [None] [Nuts] [Dairy] [Gluten] [Soy]  |
|                                       |
| Prepared: [Now v]  Pickup By: [+2h v] |
| Public Area: [ North Campus        ]  |
| Private Pickup Info (hidden til OK):  |
| [ Apt 204, call on arrival         ]  |
|                                       |
| [           Publish Meal           ]  |
|---------------------------------------|
| [Discover] [Share] [Requests] [Plan] [Me]
+---------------------------------------+
```

*`My Posts` tab displays each donor listing with remaining portions and `[Pause] [Edit] [Close]` actions.*

---

### S6. Requests Management Screen (`RequestsScreen`)
```text
+---------------------------------------+
| Requests      [ Incoming | Outgoing ] |
|---------------------------------------|
| (Incoming View - Donor)               |
| +-----------------------------------+ |
| | Vegetable Pulao  •  Rohan         | |
| | Requested: 1 portion  [Pending]   | |
| | Note: "Will pick up at 7:45 PM"   | |
| | [  Decline  ]      [   Accept   ] | |
| +-----------------------------------+ |
|                                       |
| (Outgoing View - Receiver)            |
| +-----------------------------------+ |
| | Homemade Pasta   •  From Meera    | |
| | 1 portion           [Accepted]    | |
| | +-------------------------------+ | |
| | | Pickup Info Unlocked:         | | |
| | | Block B, Apt 204 by 9:00 PM   | | |
| | +-------------------------------+ | |
| | [ Cancel Request ]                | |
| +-----------------------------------+ |
|---------------------------------------|
| [Discover] [Share] [Requests] [Plan] [Me]
+---------------------------------------+
```

---

### S7. Weekly Planner, Recipes & Grocery List (`PlannerScreen`)
```text
+---------------------------------------+
| Planner   [ Plan | Recipes | Grocery ]|
|---------------------------------------|
| Monday                                |
|  • Breakfast: Oats & Fruit            |
|  • Lunch:     Veg Pulao   [Share +]   |
|  • Dinner:    + Assign Recipe         |
|                                       |
| (Grocery Tab)                         |
| Produce                               |
|  [x] Spinach (1 bunch)                |
|  [ ] Carrots (500 g)                  |
| Pantry                                |
|  [ ] Basmati Rice (1 kg)              |
|  [+ Add Grocery Item]                 |
|---------------------------------------|
| [Discover] [Share] [Requests] [Plan] [Me]
+---------------------------------------+
```

---

### S8. Profile & Settings Screen (`ProfileScreen`)
```text
+---------------------------------------+
| Profile & Settings                    |
|---------------------------------------|
|  (A)  Ananya Sharma                   |
|       ananya@example.com              |
|       Area: North Campus     [Edit]   |
|                                       |
|  Saved Dietary Tags                   |
|  [Veg] [Dairy-Free]                   |
|  Allergen Exclusions                  |
|  [Nuts]                               |
|                                       |
|  Appearance                           |
|  Theme:  ( ) System  (o) Light ( ) Dark
|                                       |
|  [             Sign Out            ]  |
+---------------------------------------+
| [Discover] [Share] [Requests] [Plan] [Me]
+---------------------------------------+
```

---

## 3. Next Phase Handoff (Phase 8)

Phase 8 (**Prototype Development**) will turn these wireframes into a working interactive Flutter prototype inside `Common-Template/Source-Code/`, verified with `flutter analyze`, `flutter test`, and development screenshots in `Common-Template/assets/screenshots/`.
