# Missing and Incomplete Features

Priorities: **P0** critical, **P1** essential to the core app, **P2** important improvement, **P3** optional.

Defects in existing code are in [TECHNICAL_ISSUES.md](TECHNICAL_ISSUES.md). "Task" refers to [DEVELOPMENT_ROADMAP.md](DEVELOPMENT_ROADMAP.md), and D1–D7 to the [open decisions](PROJECT_ANALYSIS.md#8-decisions-needed-from-the-project-owner).

## Overview

| ID | Feature | Today | Priority | Task |
|---|---|---|---|---|
| F-01 | Backend and data storage | Missing | P0 | 4.1–4.3 |
| F-02 | Authentication and session | UI only | P0 | 2.4, 4.4 |
| F-03 | Waste entry | UI only | P1 | 2.5, 4.5 |
| F-04 | Pickup request | UI only | P1 | 3.1, 4.6 |
| F-05 | Request history and tracking | UI only | P1 | 3.2, 4.6 |
| F-06 | Staff processing of requests | Missing | P1 | 4.10 |
| F-07 | Real waste totals and history | Partial | P1 | 2.6, 4.5 |
| F-08 | Price list from data | Partial | P1 | 4.5 |
| F-09 | Complete Arabic and English | Partial | P1 | 2.8 |
| F-10 | Profile and account | Missing | P1 | 3.6 |
| F-11 | Privacy policy and account deletion | UI only | P1 | 2.9, 7.3 |
| F-12 | Points and rank | UI only | P2 | 3.4, 4.7 |
| F-13 | Monthly totals | Missing | P2 | 3.5 |
| F-14 | Notifications | UI only | P2 | 3.7, 4.8 |
| F-15 | Payment or payout method | UI only | P2 | 3.3 |
| F-16 | Customer support | UI only | P2 | 2.9 |
| F-17 | Map and location | Missing | P2 | 5.5 |
| F-18 | News and recycling guidance | UI only | P3 | 3.9 |
| F-19 | Scanning | Missing | P3 | 3.8 |
| F-20 | Nearby recycling centres | Missing | P3 | Not scheduled |

## P0: Critical

### F-01 Backend and data storage
- **Missing:** any server, database, network layer or local storage.
- **Why it matters:** every other real feature depends on it.
- **Implement:** choose the platform (D1); define the data model for users, categories, prices, waste entries, pickup requests and points; add real data sources behind repository interfaces.
- **Files:** `pubspec.yaml`, `lib/main.dart`, new `lib/core/network/`, each feature's `data/` folder, the main `AndroidManifest.xml`.
- **Depends on:** D1.

### F-02 Authentication and session
- **Missing:** credential checks, validation, sign-up, password reset, "Remember", session restore and a real logout.
- **Why it matters:** without user identity, no data can belong to anyone.
- **Implement:** `AuthRepository` and `SessionController`; a validated sign-in form with loading and error states; sign-up and reset screens; a session check on launch; secure token storage.
- **Files:** `sign_in_page.dart`, `splash_page.dart`, `settings_page.dart`, `router.dart`, `routes.dart`; new `sign_up_page.dart`, `forgot_password_page.dart`.
- **Depends on:** T-02 for logout; F-01 for the real service. Screens can be built first against a mock.

## P1: Essential

### F-03 Waste entry
- **Missing:** a form. "Manual" on Home opens Categories, where "Manual" shows "No manual flow configured". The `onCategoryManual` callback exists but is never passed.
- **Why it matters:** this is the source of all totals, income and points.
- **Implement:** material, weight and date with validation; estimated income from the price list; save, confirm and refresh totals. Decide whether self-reported weight counts, or only weight confirmed at pickup (part of D4).
- **Files:** `categories_page.dart`, `menu_navigator.dart`, `data_display_page.dart`, `categories_controller.dart`; new `add_waste_page.dart`.
- **Depends on:** shared state setup (2.3).

### F-04 Pickup request
- **Missing:** any input. `AgentFollowUpPage` shows a fixed "Mon-Fri", "5-9 pm" and "MAADI 7790", and confirmation is shown without sending anything.
- **Why it matters:** it is the app's main service, and users are currently told a request was sent when it was not.
- **Implement:** materials and estimated weight, address, date, time slot and notes; validation; submission with loading and failure states; a confirmation showing the request number.
- **Files:** `shopping_page.dart`, `agent_follow_up_page.dart`, `confirmation_order_page.dart`; new `features/pickup/`.
- **Depends on:** F-01 and F-02 for real submission; includes the fix for T-13.

### F-05 Request history and tracking
- **Missing:** a request list and status. Tracking asks for an ID that the app never gives to the user.
- **Why it matters:** users need to know whether and when someone is coming.
- **Implement:** a "My requests" list and a detail page with a status timeline (requested, scheduled, collected, cancelled) and cancellation. Make the ID search secondary or remove it.
- **Files:** `TrackRequestsPage` in `services_page.dart`; new pages in `features/pickup/`.
- **Depends on:** F-04.

### F-06 Staff processing of requests
- **Missing:** nothing in this repository lets anyone see, schedule or complete a request.
- **Why it matters:** F-04 and F-05 have no real effect without it.
- **Implement:** at minimum a protected list where staff change status and enter the collected weight. This can be a small web page or the hosted platform's console at first.
- **Files:** separate application or backend module.
- **Depends on:** D5, F-01, F-04.

### F-07 Real waste totals and history
- **Missing:** real data, a working delete action, an empty state, and a way to switch between the two views. Home duplicates the figures as literals.
- **Why it matters:** Home and Total Waste would contradict each other as soon as one becomes real.
- **Implement:** one shared controller for both screens; a visible switch; delete with confirmation; totals calculated from entries.
- **Files:** `total_waste_page.dart`, `total_waste_controller.dart`, `_ImpactCard` in `data_display_page.dart`.
- **Depends on:** F-03, task 2.3.

### F-08 Price list from data
- **Missing:** prices are 5 literals inside the page. Wood has no price, and prices do not match the income shown elsewhere.
- **Why it matters:** prices determine what users expect to earn.
- **Implement:** a price entity with a numeric amount, currency and category ID; loading and error states; proper currency formatting.
- **Files:** `price_list_page.dart`; new data and domain folders.
- **Depends on:** D3, F-01.

### F-09 Complete Arabic and English
- **Missing:** Arabic on about half the screens (T-25), and saving the chosen language (T-26).
- **Why it matters:** Arabic users currently meet English at sign-in and in the pickup flow.
- **Implement:** move all text to the ARB files, remove every `isAr` check, replace text baked into images, save the choice, and check every screen right to left.
- **Files:** every page, `lib/l10n/*.arb`, `locale_controller.dart`.
- **Depends on:** nothing; best done before more screens are added.

### F-10 Profile and account
- **Missing:** no profile screen or user entity. The name and city are literals in `PointsCollectionPage`.
- **Why it matters:** pickups need a name, phone number and address.
- **Implement:** view and edit name, phone, city and saved addresses; show the real user on Points and, as in the mock, on Home.
- **Files:** new `features/profile/`, `points_collection_page.dart`, `data_display_page.dart`, `settings_page.dart`.
- **Depends on:** F-02.

### F-11 Privacy policy and account deletion
- **Missing:** `_PrivacyPage` says "This is a placeholder page."
- **Why it matters:** both stores require a privacy policy, and apps with sign-up must offer account deletion.
- **Implement:** the real text, also hosted at a public URL, and a delete-account action. The text needs review by someone qualified.
- **Files:** `settings_page.dart`.
- **Depends on:** F-02; final text from the owner.

## P2: Important

### F-12 Points and rank
- **Missing:** any rule or data. Every value is a literal.
- **Why it matters:** points are one of the five main tabs and the app's incentive, so invented values undermine trust.
- **Implement:** an earning rule calculated on the server, a points history and real progress. Add rank only if there is something to rank.
- **Files:** `points_collection_page.dart`; new data layer.
- **Depends on:** D4, F-03 or F-06.

### F-13 Monthly totals
- **Missing:** the "Total kg per month" screen designed in `total_month_full.png`.
- **Why it matters:** it is part of the original design and shows users their progress over time.
- **Implement:** weight and income per month, with a link from Total Waste.
- **Files:** `features/total_waste/`.
- **Depends on:** F-07, with dates on entries. `WasteCategory` currently has none.

### F-14 Notifications
- **Missing:** delivery, an inbox and a saved setting. Two bell icons do nothing.
- **Why it matters:** users should hear about pickup changes without opening the app.
- **Implement:** push notifications on pickup status changes, an inbox, and a stored preference. Hide the bells until then.
- **Files:** `shopping_page.dart`, `points_collection_page.dart`, `settings_page.dart`, platform configuration.
- **Depends on:** F-01, F-05.

### F-15 Payment or payout method
- **Missing:** everything beyond selecting a card in memory. The flow is not connected to an order.
- **Why it matters:** the app promises income but has no way to settle it.
- **Implement:** start with cash only and store the choice on the request. Add a payment provider later if D2 calls for one.
- **Files:** `payment_methods_page.dart`, pickup flow.
- **Depends on:** D2, F-04.

### F-16 Customer support
- **Missing:** Chat, Call and Email only show messages.
- **Why it matters:** users with a missed pickup have no way to reach anyone.
- **Implement:** open the phone and email apps. Remove Chat unless a provider is chosen.
- **Files:** `CustomerSupportPage` in `services_page.dart`.
- **Depends on:** real contact details.

### F-17 Map and location
- **Missing:** the order page shows a grey box with a map icon.
- **Why it matters:** an exact location helps drivers where written addresses are unclear.
- **Implement:** choosing the pickup point on a map with location permission, and typed address entry as the alternative.
- **Files:** `agent_follow_up_page.dart`, platform configuration.
- **Depends on:** F-04, a maps provider account.

## P3: Optional

### F-18 News and recycling guidance
- **Missing:** the two News tiles do nothing.
- **Why it matters:** sorting guidance improves the quality of collected material.
- **Implement:** a detail page, with sorting tips per category as a useful first set of content.
- **Files:** `_NewsTile` in `sections_page.dart`; new `features/news/`.
- **Depends on:** written content.

### F-19 Scanning
- **Missing:** offered in Home and Categories but not built.
- **Why it matters:** an option that always fails looks broken, so hide it until D6 is decided.
- **Implement:** barcode reading is moderate work; recognising materials from a photo is a separate project.
- **Files:** `data_display_page.dart`, `categories_page.dart`, camera permissions.
- **Depends on:** D6, F-03.

### F-20 Nearby recycling centres
- **Missing:** not present, and not indicated anywhere in the project.
- **Why it matters:** useful only if users can also drop waste off themselves.
- **Implement:** a location list and map, if the owner wants it.
- **Files:** new feature folder.
- **Depends on:** F-17, and a source of location data.
