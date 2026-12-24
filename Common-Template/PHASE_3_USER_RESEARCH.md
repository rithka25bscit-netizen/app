# Phase 3 — User Research: Community Meal Sharing

**Application Name:** Mealiva  
**Platform:** Cross-Platform Mobile & Web (Flutter — `Common-Template/Source-Code/`)  
**Phase:** Phase 3 — User Research  
**Builds On:** [PHASE_1_PROJECT_PLANNING.md](PHASE_1_PROJECT_PLANNING.md), [PHASE_2_REQUIREMENT_ANALYSIS.md](PHASE_2_REQUIREMENT_ANALYSIS.md)

---

## 1. Research Objectives

Phase 3 examines the practical, social, and logistical problems faced by community members (home cooks, students, neighbors, and families) when sharing surplus meals or searching for shared food locally. These findings directly inform Mealiva's UI/UX design, trust safeguards, and workflow simplicity in subsequent phases.

### Key Research Questions
1. Why does surplus home-cooked food still go to waste even when neighbors or peers nearby want affordable, fresh meals?
2. What makes **Meal Sharers** hesitate to post extra portions publicly?
3. What makes **Food Seekers** hesitate to request or consume community-shared meals?
4. Where do existing informal channels (group chats, notice boards, word of mouth) break down during pickup coordination?

---

## 2. Community Member Segments Studied

| Segment | Typical Context | Primary Motivation | Biggest Friction |
|---|---|---|---|
| **Home Cooks & Families** | Cooks extra portions or batch-preps for the week | Avoid throwing away good food; help neighbors | Posting takes too long; worried about sharing home address publicly |
| **Students & Hostel Residents** | Tight budgets, busy exam/class schedules, limited cooking access | Find fresh, home-style meals nearby quickly | Hard to tell if food is still available or safe for allergies |
| **Working Professionals** | Irregular work hours; occasional surplus groceries or cooked meals | Save time and reduce waste on busy weekdays | Missed pickup windows and back-and-forth messaging |
| **Dietary-Restricted Members** | Vegetarian, vegan, halal, gluten-free, or nut/dairy allergy needs | Safely identify compatible meals without awkward questioning | Unstructured posts omit ingredients and cross-contact details |

---

## 3. Core Problems Faced in Community Meal Sharing

### P1 — Food Safety, Freshness & Allergen Uncertainty
- **Problem:** Seekers often cannot tell when a meal was cooked, how it has been stored, what core ingredients it contains, or whether common allergens (nuts, dairy, gluten, soy, shellfish) are present.
- **Impact:** Seekers skip available meals out of caution, or sharers face repetitive clarifying questions before anyone claims the food.

### P2 — Privacy & Personal Safety Concerns
- **Problem:** Posting food in open community chats often exposes the sharer's phone number or exact apartment/house address to everyone in the group.
- **Impact:** Many potential sharers—especially solo residents and students—choose not to share meals at all rather than broadcast private location details.

### P3 — Coordination Chaos & Double-Booking
- **Problem:** Informal group chats lack inventory tracking. Several seekers may message *"I'll take it!"* at the same time for only 1–2 portions, creating confusion and disappointment.
- **Impact:** Sharers get overwhelmed replying to late messages, and seekers travel or wait for meals already claimed by someone else.

### P4 — No-Shows & Missed Pickup Windows
- **Problem:** Seekers sometimes claim a portion without committing to a pickup window and then fail to show up, leaving the sharer unable to offer the food to someone else before it spoils.
- **Impact:** Food still goes to waste and sharers lose motivation to post again.

### P5 — Stale Listings & Expiry Blindness
- **Problem:** Older posts remain visible long after the food has been picked up or passed its safe consumption window.
- **Impact:** Seekers lose trust in the platform when most listings they tap turn out to be unavailable or expired.

### P6 — Poor Discoverability & Dietary Mismatch
- **Problem:** Free-form text announcements bury crucial details like portion count, vegetarian/halal status, and pickup deadline inside long paragraphs.
- **Impact:** Members with specific dietary or time constraints struggle to filter out irrelevant meals quickly.

### P7 — Social Stigma & Embarrassment When Requesting Food
- **Problem:** Publicly replying in a neighborhood or campus group chat to ask for free or surplus food can feel uncomfortable or stigmatizing.
- **Impact:** People who would genuinely benefit from shared meals avoid requesting them publicly.

### P8 — High Posting Effort for Busy Cooks
- **Problem:** After cooking and cleaning up, sharers have low energy for filling out lengthy forms.
- **Impact:** If creating a listing takes more than ~30–60 seconds, sharers abandon the workflow and discard leftovers.

---

## 4. Research-to-Solution Mapping

| Problem ID | Community Pain Point | Mealiva Design & Product Solution | Phase 2 Traceability |
|---|---|---|---|
| **P1** | Safety, freshness & allergen uncertainty | Mandatory `Prepared At` timestamp, `Pickup By` deadline, and quick-select allergen/dietary chips on every listing | `RA-02` |
| **P2** | Privacy risk from public address exposure | Progressive disclosure: show only `areaLabel` publicly; reveal `pickupInstructions` only after status becomes `Accepted` | `RA-11` |
| **P3** | Overbooking & chat chaos | Atomic `remainingPortions` counter; auto-transition to `Claimed` at `0`; block requests exceeding available portions | `RA-03`, `RA-07`, `RA-08` |
| **P4** | No-shows & wasted pickup windows | Explicit pickup window + optional seeker pickup note + fast `Decline` / `Cancel` flow that restores portions | `RA-08`, `RA-10` |
| **P5** | Stale or expired meal posts | Clear status badges (`Available`, `Claimed`, `Paused`, `Expired`) and automatic filtering of inactive posts in the feed | `RA-01`, `RA-04` |
| **P6** | Hard-to-find dietary matches | Structured search + multi-select dietary and allergen-exclusion filters in `Find Food` | `RA-05`, `RA-06` |
| **P7** | Public stigma around asking for meals | Private 1-to-1 request workflow (`Pending` -> `Accepted` / `Declined` -> `Completed`) without public comment threads | `RA-07`, `RA-09` |
| **P8** | Posting fatigue after cooking | Fast 30-second share form with sensible defaults and one-tap reuse from Phase 1 planned meals/recipes | `RA-01`, `RA-12` |

---

## 5. Key Takeaways & UX Principles for Next Phases

1. **Speed First for Sharers:** Sharing a meal must require minimal typing—use tap-friendly chips for portions, dietary tags, allergens, and standard pickup windows.
2. **Trust Through Structured Transparency:** Surface freshness (`Prepared At`), `Pickup By`, and allergen badges right on the meal card rather than hiding them in prose.
3. **Privacy by Default:** Never display exact pickup addresses or private contact info to unapproved viewers.
4. **Dignified, Conflict-Free Requests:** Keep requests private, structured, and state-driven (`Pending`, `Accepted`, `Declined`, `Cancelled`, `Completed`) so both sides always know what happens next.
5. **Zero-Waste Feedback Loop:** Make portion updates and cancellations effortless so unclaimed or cancelled portions immediately return to `Available`.

---

## 6. Next Phase Handoff (Phase 4)

Phase 4 will translate these validated community insights and Phase 2 requirements into concrete **System Architecture, UI/UX Wireframes & Screen Flows, and Flutter Implementation** inside `Common-Template/Source-Code/`.
