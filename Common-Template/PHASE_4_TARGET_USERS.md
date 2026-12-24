# Phase 4 — Define Target Users: Mealiva

**Application Name:** Mealiva  
**Platform:** Cross-Platform Mobile & Web (Flutter — `Common-Template/Source-Code/`)  
**Phase:** Phase 4 — Define Target Users  
**Builds On:** [PHASE_1_PROJECT_PLANNING.md](PHASE_1_PROJECT_PLANNING.md), [PHASE_2_REQUIREMENT_ANALYSIS.md](PHASE_2_REQUIREMENT_ANALYSIS.md), [PHASE_3_USER_RESEARCH.md](PHASE_3_USER_RESEARCH.md)

---

## 1. Overview

Phase 4 formally defines the primary and secondary target users of **Mealiva**—specifically **Food Donors**, **Food Receivers**, and **Community Members**—along with their roles, motivations, technical comfort, accessibility needs, and key workflows in the app.

A single user account can switch smoothly between roles (e.g., a community member who shares extra dinner portions on Monday and requests a lunch meal on Thursday), keeping participation stigma-free and natural.

---

## 2. Primary Target User Groups

### 1. Food Donors (Meal Sharers & Surplus Providers)
People who cook extra portions, prepare weekly batch meals, or have surplus fresh food they want to share rather than waste.

- **Who They Are:** Home cooks, parents/families, apartment residents, hostel/PG cooks, small event hosts, and batch meal-preppers.
- **Core Goals:**
  - Share extra cooked meals or ingredients quickly before they spoil.
  - Ensure food reaches someone who can pick it up on time.
  - Protect personal privacy (no public address/phone broadcasting).
- **Key Concerns:** Posting takes too much time; fear of overbooking or no-shows; concern that receivers might misunderstand allergens or freshness.
- **Primary Mealiva Actions:** Post meal listings (`Share Meal`), specify portions/dietary tags/allergens/pickup window, review incoming requests (`Accept` / `Decline`), and mark pickups `Completed`.

---

### 2. Food Receivers (Meal Seekers & Recipients)
People looking to discover and request safe, freshly prepared meals or surplus food nearby with dignity and clarity.

- **Who They Are:** College students living away from home, busy entry-level workers, people facing temporary food/budget gaps, and neighbors seeking home-cooked options.
- **Core Goals:**
  - Quickly find available meals nearby that match their dietary and allergen needs.
  - Know upfront how many portions remain and when pickup is allowed.
  - Request food privately without public social awkwardness.
- **Key Concerns:** Unclear ingredients or allergens, stale listings that were already claimed, and uncertainty about whether a request was approved.
- **Primary Mealiva Actions:** Browse `Find Food`, search and filter by dietary/allergen tags, inspect meal details, send portion requests, track status (`Pending` -> `Accepted` -> `Completed`), and view revealed pickup details once accepted.

---

### 3. Community Members (Dual-Role Neighbors, Planners & Local Organizers)
Everyday participants who engage with Mealiva both for personal meal planning/prep and for local mutual food sharing within campuses, housing societies, or neighborhoods.

- **Who They Are:** Neighborhood residents, campus club volunteers, co-living/apartment community members, and household meal planners.
- **Core Goals:**
  - Organize personal weekly meals and grocery lists while sharing extra portions seamlessly with neighbors.
  - Build a trustworthy, low-waste local food-sharing culture.
  - Participate flexibly as a donor, receiver, or household planner from one interface.
- **Key Concerns:** Unverified or inactive listings, confusing role switching, and lack of clear community norms around freshness and timely pickup.
- **Primary Mealiva Actions:** Maintain personal meal plans/recipes, convert surplus portions into shared listings, participate in local sharing, and follow community safety/freshness standards.

---

## 3. Representative User Personas

| Persona | User Group | Context & Routine | Needs from Mealiva |
|---|---|---|---|
| **Ananya (Home Cook & Donor)** | Food Donor | Cooks dinner for 4 in a 2-person apartment; often has 2 extra portions left | 30-second meal posting, portion auto-decrement, private address reveal only after acceptance |
| **Rohan (Hostel Student)** | Food Receiver | Final-year student with evening lab hours and a tight monthly food budget | Fast dietary filters (Veg), clear pickup window, discreet 1-to-1 request status updates |
| **Meera (Community Member & Planner)** | Community Member | Plans weekly family meals on Sundays; occasionally shares surplus or picks up neighbor dishes | Unified dashboard linking weekly meal prep, recipes, sharing, and request tracking |
| **Karthik (Allergy-Sensitive Seeker)** | Food Receiver | Avoids peanuts and dairy; works nearby and checks Mealiva before dinner | Prominent allergen warnings and allergen-exclusion filters on the meal feed |

---

## 4. Target User Needs & Capability Matrix

| User Group | Primary Screens Used | Key Permissions & Capabilities | Trust / Safety Guardrails Needed |
|---|---|---|---|
| **Food Donors** | `Share Meal`, `My Listings`, `Incoming Requests` | Create/edit/pause listings, accept/decline requests, mark pickup complete | Pickup instructions hidden until `Accepted`; automatic `Claimed` lock at `0` portions |
| **Food Receivers** | `Find Food`, `Meal Details`, `My Requests` | Search/filter meals, submit requests (`<= remainingPortions`), cancel before pickup | Mandatory freshness timestamp (`Prepared At`), `Pickup By` deadline, explicit allergen tags |
| **Community Members** | `Home / Planner`, `Recipes`, `Grocery List`, `Share / Find` | Switch seamlessly between planning, donating, and receiving | Consistent Material 3 navigation, clear status badges, offline-first persistence |

---

## 5. Accessibility, Inclusivity & Adoption Considerations

1. **Dignity & Neutral Language:** Use welcoming, community-first phrasing (*"Share Meal"*, *"Available Portions"*, *"Pickup Request"*) so receivers never feel stigmatized.
2. **Low Technical Barrier:** Clean icons, clear status chips (`Available`, `Pending`, `Accepted`, `Completed`), and minimal required typing support users across all comfort levels.
3. **Dietary & Cultural Inclusivity:** First-class support for Vegetarian, Vegan, Halal, Gluten-Free, and explicit allergen tagging serves diverse local communities safely.
4. **Offline-First & Mobile-First Design:** Works reliably on mid-range Android devices with intermittent connectivity (`Source-Code/`).

---

## 6. Next Phase Handoff (Phase 5)

Phase 5 (**Feature Planning**) will list and prioritize the exact features and screens tailored to Food Donors, Food Receivers, and Community Members based on these user profiles and Phase 1–3 findings.
