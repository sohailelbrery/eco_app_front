# Implementation Plan

Status: **waiting for approval. No code has been changed.**

This plan turns [DEVELOPMENT_ROADMAP.md](DEVELOPMENT_ROADMAP.md) into 68 small tasks, numbered in the order I recommend doing them. `T-xx` refers to [TECHNICAL_ISSUES.md](TECHNICAL_ISSUES.md), `F-xx` to [MISSING_FEATURES.md](MISSING_FEATURES.md), `D1`–`D7` to the [open decisions](PROJECT_ANALYSIS.md#8-decisions-needed-from-the-project-owner), and "Roadmap" to the original task number.

## 1. Recommended order

| Stage | Tasks | Result | Effort |
|---|---|---|---|
| 1. Safe baseline and bug fixes | 01–11 | Work is backed up, navigation and layout work | 31 h |
| 2. Foundations | 12–19 | Theme, shared state, full Arabic and English, data contract | 42 h |
| 3. Account | 20–24 | Sign-in, sign-up, session and profile on mock data | 18 h |
| 4. Waste | 25–29 | Users can record waste and see consistent totals | 18 h |
| 5. Pickup | 30–36 | Users can request and follow a pickup | 35 h |
| 6. Backend | 37–44 | Mock data replaced by real data | 82–130 h |
| 7. Quality | 45–55 | Tested, accessible, fast and secure | 80 h |
| 8. Release | 56–60 | Available in the stores | 32 h |
| **First release** | **01–60** | | **338–386 h** |
| 9. Later features | 61–68 | Points, monthly totals, notifications, map, news, scanning | 69 h |

The totals match the roadmap (407–455 h).

### Differences from the roadmap order

1. **The data contract (task 19) comes before the feature screens**, so the mock data has the same shape as the real data.
2. **Work is grouped by feature** (account, waste, pickup). Each stage ends with something you can use and review.
3. **Tests are written inside each task.** Tasks 51–53 only fill gaps.
4. **Points, notifications and other optional features move after the first release.** Task 05 hides controls that lead nowhere until their feature exists.

### What can run in parallel

- Task 12 (your decisions) can start now. Tasks 19, 35, 37 and 43 depend on the answers.
- Tasks 06–10 are independent of each other once task 03 is finished.
- Stage 4, and task 24, can be done in either order after stages 2 and 3.
- Task 56 can start as soon as the name, icon and app ID are decided.

## 2. Rules for every task

- One branch and one reviewable change per task, merged before the next dependent task starts.
- A task is finished only when `flutter analyze` is clean, all tests pass, and its acceptance criteria are met.
- All new text goes into both ARB files. All new screens are checked in Arabic, at 360×640 and at 412×915.
- Money is stored as whole minor units (cents or piastres) and weight as grams, to avoid rounding errors.
- Pages talk to a controller, a controller to a repository interface. Pages never create a data source.
- Mark the matching item in [PROJECT_PROGRESS.md](PROJECT_PROGRESS.md) when all its tasks are done.

### Packages the plan would add

Each is added only in the task shown, after your approval.

| Package | Purpose | Task |
|---|---|---|
| `shared_preferences` | Language and onboarding settings | 16 |
| `url_launcher` | Phone, email and policy links | 36 |
| Backend SDK or HTTP client | Depends on D1 | 38 |
| `flutter_secure_storage` | Sign-in tokens, if the backend SDK does not store them securely | 39 |
| `integration_test` (part of Flutter) | End-to-end tests | 53 |
| Crash reporting SDK | Depends on D1 | 55 |

## 3. Checklist

**Stage 1: Safe baseline and bug fixes**
- [ ] 01 Commit and push existing work
- [ ] 02 Verify the app on a device
- [ ] 03 Test setup and CI
- [ ] 04 Fix back navigation
- [ ] 05 Fix menu, tabs and dead controls
- [ ] 06 Fix logout
- [ ] 07 Fix controller lifetimes
- [ ] 08 Fix layout overflows
- [ ] 09 Fix Arabic price tabs and button colours
- [ ] 10 Correct text and mock figures
- [ ] 11 Remove unused code and format

**Stage 2: Foundations**
- [ ] 12 Record product decisions
- [ ] 13 Theme and design values
- [ ] 14 Shared widgets
- [ ] 15 App state and error handling
- [ ] 16 Saved preferences
- [ ] 17 Localise entry, settings and service screens
- [ ] 18 Localise main screens
- [ ] 19 Data model and backend contract

**Stage 3: Account**
- [ ] 20 Auth repository and session
- [ ] 21 Sign-in form
- [ ] 22 Sign-up and password reset
- [ ] 23 Route guard, session restore and logout
- [ ] 24 Profile

**Stage 4: Waste**
- [ ] 25 Categories and prices from repositories
- [ ] 26 Waste entry repository
- [ ] 27 Add Waste form
- [ ] 28 Shared totals on Home and Total Waste
- [ ] 29 History, view switch and delete

**Stage 5: Pickup**
- [ ] 30 Pickup model and repository
- [ ] 31 Pickup request form
- [ ] 32 Submission and confirmation
- [ ] 33 My requests list
- [ ] 34 Request detail and cancellation
- [ ] 35 Payment choice
- [ ] 36 Support, FAQ and privacy

**Stage 6: Backend**
- [ ] 37 Backend environments and schema
- [ ] 38 Connect the app
- [ ] 39 Real authentication and profile
- [ ] 40 Real categories and prices
- [ ] 41 Real waste entries and totals
- [ ] 42 Real pickup requests
- [ ] 43 Staff tool
- [ ] 44 Offline behaviour

**Stage 7: Quality**
- [ ] 45 Loading, empty, error and success states
- [ ] 46 Responsive layout
- [ ] 47 Accessibility
- [ ] 48 Animation
- [ ] 49 Naming and consistency
- [ ] 50 Images
- [ ] 51 Unit test gaps
- [ ] 52 Widget test gaps
- [ ] 53 Integration tests
- [ ] 54 Security review
- [ ] 55 Crash reporting

**Stage 8: Release**
- [ ] 56 App identity
- [ ] 57 Signing and build environments
- [ ] 58 Store requirements and account deletion
- [ ] 59 Documentation
- [ ] 60 Beta and release

**Stage 9: Later features**
- [ ] 61 Points screen
- [ ] 62 Points on the server
- [ ] 63 Monthly totals
- [ ] 64 Notification inbox
- [ ] 65 Push notifications
- [ ] 66 Map
- [ ] 67 News and sorting tips
- [ ] 68 Scanning

---

# Task details

Paths under `lib/` are exact for existing files. Paths marked **new** are proposals.

## Stage 1: Safe baseline and bug fixes

### 01 Commit and push existing work
Roadmap 1.1 · P0 · 1 h · T-01
- **Files:** no edits. Adds all of `lib/`, `assets/`, `l10n.yaml`, configuration and the audit documents to git.
- **Functionality:** the remote repository contains everything needed to build the app.
- **Steps:** 1) Set the git name and email. 2) Check `git status` for anything that should not be shared. 3) Commit. 4) Push to `origin/main`, or to a backup branch. 5) Clone into a temporary folder and build.
- **Depends on:** your name and email for commits, and access to the GitHub repository for the push.
- **Testing:** run `flutter pub get` and `flutter run -d chrome` from the fresh clone.
- **Acceptance:** `git status` is clean, and the clone shows every screen and image.

### 02 Verify the app on a device
Roadmap 1.2 · P0 · 3 h · T-39, T-40 (Flutter setup is already done)
- **Files:** modify `pubspec.yaml` (`intl` version only), `pubspec.lock`, `TECHNICAL_ISSUES.md`.
- **Functionality:** every "Traced" and "Needs Verification" finding is confirmed or removed.
- **Steps:** 1) Install the April debug APK, or set up the Android emulator. 2) Test each finding, starting with Back on Home (T-03). 3) Replace `intl: any` with `^0.20.2`. 4) Add the Sections card overflow found on the first run. 5) Update the issue list.
- **Depends on:** 01, and an Android phone or emulator.
- **Testing:** manual test, with notes per finding.
- **Acceptance:** no finding is still marked "Traced" or "Needs Verification" without a reason.

### 03 Test setup and CI
Roadmap 1.11 · P1 · 5 h · T-37
- **Files:** **new** `test/helpers/pump_app.dart`, `test/app/app_smoke_test.dart`, `.github/workflows/ci.yml`. Modify `app_bottom_bar.dart` and `services_page.dart` (the two analyzer notes).
- **Functionality:** every push is analysed and tested automatically.
- **Steps:** 1) Write a helper that opens any page with a chosen language and screen size. 2) Add a smoke test from splash to the shell. 3) Fix the two analyzer notes. 4) Add a workflow using Flutter 3.38.5 that runs `flutter analyze` and `flutter test`.
- **Depends on:** 01.
- **Testing:** the smoke test itself, and one deliberate failure to prove CI reports it.
- **Acceptance:** CI passes on `main` and fails when a test fails.

### 04 Fix back navigation
Roadmap 1.3 · P0 · 4 h · T-03, T-06
- **Files:** modify `lib/app/main_shell.dart`, `lib/app/menu_navigator.dart`. **New** `test/app/back_navigation_test.dart`.
- **Functionality:** Back closes the open menu page first, then returns to Home, then leaves the app.
- **Steps:** 1) Remove the `PopScope` from `MenuNavigator`. 2) Make its state public, with a `handleBack()` method that returns whether it closed something. 3) Give it a `GlobalKey` in `MainShell`. 4) In `_handleBack`, ask the menu first if it is showing, then go to Home, then call `SystemNavigator.pop()`. 5) Delete the recursive `maybePop()` call.
- **Depends on:** 03.
- **Testing:** widget tests for Back from a menu page, from each tab and from Home. Write them after the fix, because the current endless loop would hang the test run. Repeat on Android.
- **Acceptance:** Settings → Back shows Sections; Back on any other tab shows Home; Back on Home leaves the app without freezing.

### 05 Fix menu, tabs and dead controls
Roadmap 1.5 · P1 · 2 h · T-07, T-08, T-09
- **Files:** modify `main_shell.dart`, `menu_navigator.dart`, `data_display_page.dart`, `categories_page.dart`, `payment_methods_page.dart`, `points_collection_page.dart`, `shopping_page.dart`.
- **Functionality:** the Categories back arrow works, the Menu tab starts at Sections, tapping the current tab resets it, and unfinished controls are hidden.
- **Steps:** 1) Pass `onBack` to `CategoriesPage`. 2) Add `openRoot(route)` to the menu navigator, and use it instead of changing the widget key. 3) In `_goTo`, reset the tab when it is already selected. 4) Hide Scan, the bell icons and the empty "more" button.
- **Depends on:** 04.
- **Testing:** widget tests for Home → Categories → back arrow, reopening Menu, and tapping Total Waste twice.
- **Acceptance:** Categories opened from Home returns to Home, and no hidden control is reachable.

### 06 Fix logout
Roadmap 1.4 · P0 · 1 h · T-02
- **Files:** modify `settings_page.dart`. **New** `test/features/settings/logout_test.dart`.
- **Functionality:** confirming logout opens Sign In, with no way back into the app.
- **Steps:** 1) Use `Navigator.of(context, rootNavigator: true)` in `_confirmLogout`. 2) Leave session clearing to task 23.
- **Depends on:** 03.
- **Testing:** widget tests for confirm and cancel.
- **Acceptance:** confirm shows Sign In, Back does not reopen the app, and cancel changes nothing.

### 07 Fix controller lifetimes
Roadmap 1.6 · P1 · 2 h · T-10, T-11
- **Files:** modify `total_waste_controller.dart`, `services_page.dart`. **New** `test/features/total_waste/total_waste_controller_test.dart`.
- **Functionality:** leaving a page while it loads causes no error, and typed text is kept.
- **Steps:** 1) Track disposal in `TotalWasteController` and skip later notifications. 2) Remove the 1.1 s minimum. 3) Make `TrackRequestsPage` stateful and dispose its text controller.
- **Depends on:** 03.
- **Testing:** unit tests for success, failure and disposal during loading; a widget test that text survives a rebuild.
- **Acceptance:** no "used after being disposed" error, and the request ID stays in the field.

### 08 Fix layout overflows
Roadmap 1.7 · P1 · 6 h · T-17 to T-22, plus the Sections cards
- **Files:** modify `settings_page.dart`, `points_collection_page.dart`, `data_display_page.dart`, `services_page.dart`, `sections_page.dart`, `lib/main.dart`, `ios/Runner/Info.plist`. **New** `test/app/layout_test.dart`.
- **Functionality:** all content can be reached on a small phone.
- **Steps:** 1) Make Settings, Points, Support and Track scroll, with bottom space equal to `AppBottomBar.barHeight`. 2) Give Home a scroll view and a fixed-height tree area. 3) Add the bar height to the notification sheet. 4) Give Sections cards a height that fits two lines. 5) Let the Home greeting shrink. 6) Lock to portrait.
- **Depends on:** 03.
- **Testing:** open every page at 360×640 and 412×915 in both languages, and at 130% text size. Flutter tests fail automatically on overflow.
- **Acceptance:** no overflow in any of these cases; Logout and the sheet's OK button can be tapped.

### 09 Fix Arabic price tabs and button colours
Roadmap 1.8 · P1 · 3 h · T-12, T-23
- **Files:** modify `price_list_page.dart`, `lib/app/app.dart`. **New** `lib/core/theme/app_theme.dart`, `test/features/price_list/price_list_rtl_test.dart`.
- **Functionality:** the highlight matches the selected tab in Arabic, and button text is readable.
- **Steps:** 1) Use `AnimatedPositionedDirectional` with `start`. 2) Create a basic `ThemeData` with a green colour scheme and button text colours. 3) Set it on `MaterialApp`.
- **Depends on:** 03.
- **Testing:** compare highlight and label positions in both directions; check the button text colour.
- **Acceptance:** all three tabs highlight correctly in Arabic, and no button shows purple text.

### 10 Correct text and mock figures
Roadmap 1.9 · P2 · 2 h · T-16
- **Files:** modify `sign_in_page.dart`, `mock_total_waste_datasource.dart` (in `total_waste`), `mock_categories_datasource.dart`, `price_list_page.dart`, `data_display_page.dart`, `total_waste_page.dart`.
- **Functionality:** spelling is correct and sample figures agree.
- **Steps:** 1) Fix "SING IN", "Forget Password?", "metall" and "wood". 2) Choose one set of sample prices and recalculate totals and income. 3) Add a sample wood price. 4) Show CO₂ in kg. 5) Replace "Plastic saved" with a neutral label.
- **Depends on:** 03.
- **Testing:** a unit test that category weights and incomes add up to the summary.
- **Acceptance:** Home, Total Waste and Price List agree with each other.

### 11 Remove unused code and format
Roadmap 1.10 · P2 · 2 h · T-29, T-35, T-42
- **Files:** delete `lib/features/points/`, `lib/features/data_flow/`, `lib/features/services/presentation/pages/categories_page.dart`, `lib/app/widgets/eco_page.dart`, `lib/l10n/l10n_ext.dart`, `lib/l10n/app_localizations*.dart`. Modify `l10n.yaml` (comment). Format the rest.
- **Functionality:** no change in behaviour.
- **Steps:** 1) Confirm again that nothing imports each file. 2) Delete in one commit. 3) Run `dart format lib test` in a separate commit. 4) Add a format check to CI.
- **Depends on:** 04–10, so that formatting does not conflict with the fixes. Your approval of the deletions.
- **Testing:** full test run and a Chrome build.
- **Acceptance:** tests pass, and only one `CategoriesPage` and one `TotalWasteController` remain.

## Stage 2: Foundations

### 12 Record product decisions
Roadmap 2.1 · P0 · 4 h
- **Files:** **new** `docs/DECISIONS.md`.
- **Functionality:** a written answer and reason for D1–D7, plus whether income counts from the user's own weight or only from weight confirmed at pickup.
- **Steps:** 1) Review the recommendations. 2) Decide. 3) Record the decision and date.
- **Depends on:** you, or the product owner.
- **Testing:** none.
- **Acceptance:** every question has one clear answer.

### 13 Theme and design values
Roadmap 2.2 · P1 · 3 h · T-24, T-30
- **Files:** fill `app_colors.dart`, `app_text.dart`, `app_sizes.dart`, `app_shadows.dart` in `lib/core/theme/`; extend `app_theme.dart`.
- **Functionality:** one source for colours, text styles, spacing and shadows.
- **Steps:** 1) Collect the repeated values. 2) Keep the brand green for decoration. 3) Choose a darker green for text and buttons. 4) Define button, input, card and sheet themes.
- **Depends on:** 09, 11.
- **Testing:** a unit test that text and background pairs reach 4.5:1 contrast.
- **Acceptance:** the contrast test passes and the app still resembles the design mocks.

### 14 Shared widgets
Roadmap 2.2 · P1 · 5 h · T-30
- **Files:** **new** in `lib/app/widgets/`: `eco_page_scaffold.dart`, `eco_back_button.dart`, `eco_primary_button.dart`, `eco_card.dart`, `eco_sheet_option.dart`. Modify `eco_header.dart` and the pages that contain copies.
- **Functionality:** the wave header, back button, main button, card and sheet option each exist once.
- **Steps:** 1) Build each widget from an existing version. 2) Replace copies one page at a time. 3) Delete the private copies.
- **Depends on:** 13.
- **Testing:** widget tests for each shared widget; the layout tests from task 08 still pass.
- **Acceptance:** `header_wave.png` and the main green each appear in only one place in the code.

### 15 App state and error handling
Roadmap 2.3 · P1 · 6 h · T-31, T-46
- **Files:** **new** `lib/app/app_providers.dart`, `lib/core/error/app_failure.dart`, `lib/core/state/load_state.dart`, `test/helpers/fakes.dart`. Modify `lib/main.dart`, `total_waste_page.dart`, `total_waste_controller.dart`.
- **Functionality:** repositories are created once at startup and can be replaced in tests.
- **Steps:** 1) Define failure types (network, unauthorised, validation, unknown). 2) Define loading, data, empty and error states. 3) Register repositories with `MultiProvider`. 4) Move `TotalWastePage` to the new setup as the example.
- **Depends on:** 07, 11.
- **Testing:** unit tests for each state change; a widget test using a fake repository.
- **Acceptance:** no page creates a data source, and controllers never expose raw exception text.

### 16 Saved preferences
Roadmap 2.7 · P2 · 4 h · T-26
- **Files:** **new** `lib/core/storage/preferences_store.dart`. Modify `pubspec.yaml`, `main.dart`, `locale_controller.dart`, `splash_page.dart`, `get_started_page.dart`, `settings_page.dart`.
- **Functionality:** language, "onboarding seen" and the notification choice survive a restart.
- **Steps:** 1) Add `shared_preferences`. 2) Load preferences before `runApp`. 3) Save when they change. 4) Skip Get Started after the first visit.
- **Depends on:** 15, and approval of the package.
- **Testing:** unit tests with an in-memory store; a widget test for a second launch.
- **Acceptance:** after a restart, Arabic stays selected and Get Started is skipped.

### 17 Localise entry, settings and service screens
Roadmap 2.8 · P1 · 5 h · T-25, F-09
- **Files:** modify `app_en.arb`, `app_ar.arb`, `get_started_page.dart`, `sign_in_page.dart`, `settings_page.dart`, `services_page.dart`, `payment_methods_page.dart`, `sections_page.dart`; regenerate `lib/gen_l10n/`.
- **Functionality:** these screens are complete in both languages.
- **Steps:** 1) Name keys by feature. 2) Move the text. 3) Replace the "Get Started" image button with a real button. 4) Have an Arabic speaker review the wording.
- **Depends on:** 14.
- **Testing:** a test that both ARB files have the same keys; open each page in Arabic and check that no English sample text remains.
- **Acceptance:** no fixed user-facing text remains in these files.

### 18 Localise main screens
Roadmap 2.8 · P1 · 5 h · T-25, F-09
- **Files:** modify the ARB files, `data_display_page.dart`, `categories_page.dart`, `points_collection_page.dart`, `total_waste_page.dart`, `price_list_page.dart`, `shopping_page.dart`, `agent_follow_up_page.dart`, `confirmation_order_page.dart`. **New** `lib/core/format/formatters.dart`.
- **Functionality:** the remaining screens are complete in both languages, with localised weight, money and dates.
- **Steps:** 1) Replace every `isAr` check with ARB keys. 2) Add formatters based on `intl`. 3) Use one Arabic word for "Categories".
- **Depends on:** 17, D3 for the currency.
- **Testing:** unit tests for the formatters in both languages; the key comparison from task 17.
- **Acceptance:** searching `lib/` for `isAr` finds nothing.

### 19 Data model and backend contract
Roadmap 4.1 · P0 · 10 h
- **Files:** **new** `docs/DATA_MODEL.md`, `docs/BACKEND_CONTRACT.md`.
- **Functionality:** agreed fields, operations, errors and access rules for users, addresses, categories, prices, waste entries, pickup requests and status history.
- **Steps:** 1) List the data each screen needs. 2) Define records and relations. 3) Define request statuses and who may change them. 4) State what the server calculates. 5) Write access rules per role.
- **Depends on:** 12 (D1–D5).
- **Testing:** walk through sign-up, waste entry and pickup on paper.
- **Acceptance:** every field in stages 3–5 exists in the model, and each operation has a success and a failure response.

## Stage 3: Account

### 20 Auth repository and session
Roadmap 2.4 · P0 · 3 h · F-02
- **Files:** **new** in `lib/features/auth/`: `domain/entities/app_user.dart`, `domain/repositories/auth_repository.dart`, `data/mock_auth_repository.dart`, `presentation/controller/session_controller.dart`. Modify `app_providers.dart`.
- **Functionality:** sign in, sign up, reset, restore and sign out, with a session state of unknown, signed out or signed in.
- **Steps:** 1) Define the interface from the contract. 2) Build the mock with one test account and realistic failures. 3) Build and register the session controller.
- **Depends on:** 15, 19.
- **Testing:** unit tests for each change of state and each failure.
- **Acceptance:** a wrong password gives a typed failure, and passwords are never stored or logged.

### 21 Sign-in form
Roadmap 2.4 · P0 · 2 h · F-02, T-04
- **Files:** modify `sign_in_page.dart`. **New** `lib/core/validation/validators.dart`, `eco_text_field.dart` in `lib/app/widgets/`.
- **Functionality:** validated email and password, show/hide password, a loading state and a clear error.
- **Steps:** 1) Use a `Form` with validators. 2) Set keyboard types and autofill hints. 3) Connect it to the session controller. 4) Remove "Remember", since the session is always kept until logout.
- **Depends on:** 20, 17.
- **Testing:** unit tests for validators; widget tests for empty fields, wrong password, success and double tap.
- **Acceptance:** nobody can enter without valid details, and a double tap sends one request.

### 22 Sign-up and password reset
Roadmap 2.4 · P0 · 3 h · F-02
- **Files:** **new** `sign_up_page.dart`, `forgot_password_page.dart` in `lib/features/auth/presentation/pages/`. Modify `routes.dart`, `router.dart`, `sign_in_page.dart`.
- **Functionality:** create an account with name, email, phone and password, and request a reset.
- **Steps:** 1) Build both forms. 2) Add routes and connect the two dead links. 3) Require acceptance of the privacy policy. 4) Show the same reset message whether or not the email exists.
- **Depends on:** 21.
- **Testing:** widget tests for validation, existing email, success and the reset message.
- **Acceptance:** a new user reaches Home, and the reset page does not reveal which emails are registered.

### 23 Route guard, session restore and logout
Roadmap 2.4 · P0 · 2 h · T-04
- **Files:** modify `router.dart`, `splash_page.dart`, `settings_page.dart`, `app.dart`. **New** `test/app/route_guard_test.dart`.
- **Functionality:** only signed-in users reach the app, and returning users skip sign-in.
- **Steps:** 1) Decide the first page in splash from the session. 2) Redirect protected routes to Sign In. 3) Clear the session and user data on logout. 4) Return to Sign In if the session expires.
- **Depends on:** 06, 16, 20.
- **Testing:** tests for opening `/settings` signed out, restoring a session, and signing in as another user after logout.
- **Acceptance:** typing a protected address in the browser shows Sign In, and no data from the previous user remains.

### 24 Profile
Roadmap 3.6 · P1 · 8 h · F-10
- **Files:** **new** `lib/features/profile/` with `domain/entities/user_profile.dart`, `domain/entities/address.dart`, `domain/repositories/profile_repository.dart`, `data/mock_profile_repository.dart`, `presentation/controller/profile_controller.dart`, `presentation/pages/profile_page.dart`, `edit_profile_page.dart`, `address_form_page.dart`. Modify `menu_navigator.dart`, `routes.dart`, `sections_page.dart`, `data_display_page.dart`, `points_collection_page.dart`.
- **Functionality:** view and edit name, phone, city and saved addresses, and show the real name on Home and Points.
- **Steps:** 1) Model and repository. 2) View page. 3) Edit forms. 4) Address list with a default. 5) Replace "Mayar Mostafa" and "Cairo".
- **Depends on:** 20, 14, 18.
- **Testing:** controller unit tests; form validation; a name change appearing on Home.
- **Acceptance:** no fixed personal details remain in the code, and at least one address can be added, edited and deleted.

## Stage 4: Waste

### 25 Categories and prices from repositories
Roadmap 2.5 · P1 · 2 h · T-32, T-33, F-08
- **Files:** modify `category_item.dart`, `categories_controller.dart`, `categories_page.dart`, `price_list_page.dart`. **New** in `lib/features/price_list/`: `domain/entities/material_price.dart`, `domain/repositories/price_repository.dart`, `data/mock_price_repository.dart`, `presentation/controller/price_list_controller.dart`.
- **Functionality:** both pages read from repositories, and prices are numbers linked to a category.
- **Steps:** 1) Add localised names to the category. 2) Connect the existing controller. 3) Add the price model and controller. 4) Sort by number and delete the text parsing.
- **Depends on:** 15, 18.
- **Testing:** unit tests for all three sort orders; a widget test with a fake repository.
- **Acceptance:** categories are defined in one place, and each has a price or is clearly marked as having none.

### 26 Waste entry repository
Roadmap 2.5 · P1 · 3 h · F-03
- **Files:** **new** in `lib/features/total_waste/`: `domain/entities/waste_entry.dart`, `domain/repositories/waste_entry_repository.dart`, `data/mock_waste_entry_repository.dart`, `domain/waste_calculator.dart`.
- **Functionality:** add, list and delete entries, and calculate totals, income and CO₂.
- **Steps:** 1) Define an entry with ID, category, grams, date and status. 2) Build the in-memory repository. 3) Put all calculations in one tested class. 4) Agree on the CO₂ factors and their source.
- **Depends on:** 25, 19, CO₂ factors from you.
- **Testing:** unit tests for totals, rounding, no entries and a category without a price.
- **Acceptance:** all calculations are in one class with full test coverage.

### 27 Add Waste form
Roadmap 2.5 · P1 · 5 h · F-03
- **Files:** **new** `add_waste_page.dart` and `add_waste_controller.dart` in `lib/features/total_waste/presentation/`. Modify `menu_navigator.dart`, `categories_page.dart`, `data_display_page.dart`, `routes.dart`.
- **Functionality:** choose a material, enter weight and date, see estimated income, and save.
- **Steps:** 1) Build the form. 2) Preselect the category when opened from Categories. 3) Validate weight (above zero, with a sensible maximum) and no future date. 4) Save, confirm and return.
- **Depends on:** 26, 05.
- **Testing:** widget tests for both entry points, invalid weights, saving and a failed save.
- **Acceptance:** "No manual flow configured" is gone, and a failed save keeps what the user typed.

### 28 Shared totals on Home and Total Waste
Roadmap 2.6 · P1 · 4 h · F-07
- **Files:** modify `total_waste_controller.dart`, `total_waste_page.dart`, `data_display_page.dart`, `app_providers.dart`, the `total_waste` repository and mock.
- **Functionality:** both screens use the same data and update after each entry.
- **Steps:** 1) Provide one controller above the tabs. 2) Calculate totals from entries. 3) Replace the fixed values in `_ImpactCard`. 4) Add a "today" total for Home.
- **Depends on:** 26, 27.
- **Testing:** a widget test that adds an entry and checks both screens; a unit test for the "today" limit.
- **Acceptance:** after adding 2 kg, both screens change by 2 kg without a restart.

### 29 History, view switch and delete
Roadmap 2.6 · P1 · 4 h · F-07, T-09
- **Files:** modify `total_waste_page.dart`, splitting it into **new** `collected_view.dart`, `recycled_history_view.dart` and `waste_view_switch.dart` in `presentation/widgets/`; `main_shell.dart`.
- **Functionality:** a visible switch between the two views, and delete with confirmation.
- **Steps:** 1) Replace the nested navigator with a two-option switch. 2) Replace the unclear "point / present" bar. 3) Add delete with confirmation and undo. 4) Prevent deletion of entries already confirmed by staff.
- **Depends on:** 28.
- **Testing:** widget tests for switching, deleting, undo and an empty list.
- **Acceptance:** totals change after a deletion and return after undo.

## Stage 5: Pickup

### 30 Pickup model and repository
Roadmap 3.1 · P1 · 4 h · F-04
- **Files:** **new** `lib/features/pickup/` with `domain/entities/pickup_request.dart`, `pickup_status.dart`, `time_slot.dart`, `domain/repositories/pickup_repository.dart`, `data/mock_pickup_repository.dart`.
- **Functionality:** create, list, read and cancel requests, and list available time slots.
- **Steps:** 1) Define the model from the contract. 2) Define the allowed status changes. 3) Give each submission a unique key so a retry cannot create a duplicate. 4) Build the mock.
- **Depends on:** 19, 24, 25.
- **Testing:** unit tests for allowed and forbidden status changes, and for repeated submission.
- **Acceptance:** sending the same submission twice creates one request.

### 31 Pickup request form
Roadmap 3.1 · P1 · 7 h · F-04
- **Files:** **new** `pickup_form_page.dart` and `pickup_form_controller.dart` in `lib/features/pickup/presentation/`. Modify `shopping_page.dart`, `routes.dart`, `router.dart`. Delete `agent_follow_up_page.dart`.
- **Functionality:** choose materials with estimated weight, address, date, time slot and notes.
- **Steps:** 1) Build the sections of the form. 2) Use saved addresses, with an option to add one. 3) Offer only available dates and slots. 4) Validate and show a summary. 5) Remove the fixed "MAADI 7790" page and fake map.
- **Depends on:** 30.
- **Testing:** widget tests for each missing field, no saved address, no free slots, and Arabic layout.
- **Acceptance:** the request cannot be submitted incomplete, and every value shown was chosen by the user.

### 32 Submission and confirmation
Roadmap 3.1 · P1 · 3 h · F-04, T-13
- **Files:** modify `confirmation_order_page.dart`, `pickup_form_page.dart`, `router.dart`.
- **Functionality:** progress, failure with retry, and a confirmation with the request number.
- **Steps:** 1) Disable the button while sending. 2) Replace the form with the confirmation page. 3) Show number, date and address. 4) Offer "View request" and "Back to Home".
- **Depends on:** 31.
- **Testing:** widget tests for success, failure then retry, double tap, and Back after success.
- **Acceptance:** "Order confirmed" appears only after the repository reports success, and Back never returns to the form.

### 33 My requests list
Roadmap 3.2 · P1 · 5 h · F-05
- **Files:** **new** `my_requests_page.dart` and `my_requests_controller.dart` in `lib/features/pickup/presentation/`. Modify `services_page.dart` (remove `TrackRequestsPage`), `menu_navigator.dart`, `routes.dart`, `shopping_page.dart`.
- **Functionality:** active and past requests with status, date and number.
- **Steps:** 1) Build the list. 2) Add pull-to-refresh and an empty state with a request button. 3) Link it from the pickup tab and Services.
- **Depends on:** 30, 32.
- **Testing:** widget tests for loading, empty, error and filled lists.
- **Acceptance:** a new request appears at once, and nobody has to type an ID.

### 34 Request detail and cancellation
Roadmap 3.2 · P1 · 5 h · F-05
- **Files:** **new** `request_detail_page.dart` in `lib/features/pickup/presentation/pages/` and `status_timeline.dart` in `lib/features/pickup/presentation/widgets/`.
- **Functionality:** full details, a status timeline, and cancellation while allowed.
- **Steps:** 1) Build the detail page. 2) Build the timeline from the status history. 3) Add cancellation with confirmation. 4) Refresh the list after a change.
- **Depends on:** 33.
- **Testing:** widget tests for every status, cancelling, and a request collected in the meantime.
- **Acceptance:** collected requests cannot be cancelled, and every status has a label in both languages.

### 35 Payment choice
Roadmap 3.3 · P2 · 6 h · F-15
- **Files:** modify `payment_methods_page.dart`, `pickup_form_page.dart`, `pickup_request.dart`. **New** `lib/features/payment_methods/domain/entities/payment_method.dart`.
- **Functionality:** cash is stored on each request. Other methods appear only if D2 requires them.
- **Steps:** 1) Remove the fake card and inactive buttons. 2) Word the page as payout or payment, according to D2. 3) Save the choice with the request.
- **Depends on:** 12 (D2), 31.
- **Testing:** widget tests that the choice appears in the summary and detail pages.
- **Acceptance:** the app shows no payment option that it cannot process.

### 36 Support, FAQ and privacy
Roadmap 2.9 · P2 · 5 h · F-11, F-16
- **Files:** modify `pubspec.yaml`, `services_page.dart`, `settings_page.dart`, ARB files, `AndroidManifest.xml` and `Info.plist` (phone and email links). **New** `lib/core/config/support_config.dart`.
- **Functionality:** call and email support, a useful FAQ, and the real privacy policy.
- **Steps:** 1) Add `url_launcher`. 2) Connect Call and Email, and remove Chat. 3) Add the reviewed FAQ and policy text. 4) Show the contact details as text if no app can open them.
- **Depends on:** 17, contact details and policy text from you, approval of the package.
- **Testing:** widget tests with a fake launcher, including failure; manual test on a phone.
- **Acceptance:** "coming soon" and "placeholder" no longer appear anywhere in the app.

## Stage 6: Backend

File names here assume a hosted platform. They may change after D1.

### 37 Backend environments and schema
Roadmap 4.2 · P0 · 16–40 h · F-01
- **Files:** **new** `backend/` folder (schema, access rules, sample data, rule tests), or a separate repository.
- **Functionality:** separate development and production environments that implement the contract.
- **Steps:** 1) Create both environments under an account you own. 2) Create the schema. 3) Write access rules. 4) Add categories and prices. 5) Turn on backups. 6) Keep production secrets out of git.
- **Depends on:** 12 (D1), 19.
- **Testing:** automated rule tests for owner, another user, staff and signed-out access; one restore from backup.
- **Acceptance:** all rule tests pass, and the schema can be recreated from files in git.

### 38 Connect the app
Roadmap 4.3 · P0 · 8 h · T-38
- **Files:** **new** `lib/core/config/app_config.dart`, `lib/core/network/backend_client.dart`, `lib/core/network/failure_mapper.dart`. Modify `pubspec.yaml`, `main.dart`, `app_providers.dart`, the main `AndroidManifest.xml`.
- **Functionality:** the app reaches the correct environment and turns errors into clear failures.
- **Steps:** 1) Add the SDK or HTTP client. 2) Read the environment with `--dart-define`. 3) Add the `INTERNET` permission. 4) Set timeouts. 5) Map errors to `AppFailure`. 6) Keep mocks selectable for tests and development.
- **Depends on:** 37, 15.
- **Testing:** unit tests for timeout, no connection, 401, 404 and 500; a release build on a phone.
- **Acceptance:** a release build reaches the development backend.

### 39 Real authentication and profile
Roadmap 4.4 · P0 · 12 h · F-02, F-10
- **Files:** **new** `lib/features/auth/data/remote_auth_repository.dart`, `lib/features/profile/data/remote_profile_repository.dart`. Modify `app_providers.dart`, `session_controller.dart`.
- **Functionality:** real accounts, password reset, token refresh and profile storage.
- **Steps:** 1) Implement both interfaces. 2) Store tokens securely. 3) Handle expiry and refresh. 4) Configure the reset email. 5) End the session on the server at logout.
- **Depends on:** 38, 23, 24.
- **Testing:** repository tests against the development environment; expired token; sign-in on two devices.
- **Acceptance:** sign-up, reset and restore work on Android and iOS, and no token appears in logs.

### 40 Real categories and prices
Roadmap 4.5 · P1 · 4 h · F-08
- **Files:** **new** `remote_categories_datasource.dart`, `remote_price_repository.dart` in their features' `data/` folders. Modify `app_providers.dart`.
- **Functionality:** prices change without an app update.
- **Steps:** 1) Implement the interfaces. 2) Convert records with checks for missing fields. 3) Show the date of the last price change.
- **Depends on:** 38, 25.
- **Testing:** conversion tests with complete, incomplete and unknown data.
- **Acceptance:** a price changed in the backend appears after a refresh.

### 41 Real waste entries and totals
Roadmap 4.5 · P1 · 6 h · F-03, F-07
- **Files:** **new** `remote_waste_entry_repository.dart`. Modify the `total_waste` repository, `app_providers.dart`, backend functions.
- **Functionality:** entries are stored per user, and the server calculates totals and income.
- **Steps:** 1) Implement add, list by page and delete. 2) Calculate income on the server with the price on the entry date. 3) Read totals from the server.
- **Depends on:** 39, 40, 28, 29.
- **Testing:** repository tests; an attempt to send an altered income; two users with separate data.
- **Acceptance:** entries survive reinstalling the app, and an altered income value is ignored or rejected.

### 42 Real pickup requests
Roadmap 4.6 · P1 · 12 h · F-04, F-05
- **Files:** **new** `lib/features/pickup/data/remote_pickup_repository.dart`. Modify `app_providers.dart`, backend functions.
- **Functionality:** requests, time slots, status history and cancellation on the server.
- **Steps:** 1) Implement the interface. 2) Enforce unique submission and status rules on the server. 3) Handle a slot that was just taken. 4) Refresh the status when a page opens.
- **Depends on:** 39, 34, 35.
- **Testing:** tests for duplicate submission, a full slot, a forbidden status change and lost connection while sending.
- **Acceptance:** a lost connection never creates two requests, and users see only their own.

### 43 Staff tool
Roadmap 4.10 · P1 · 16–40 h · F-06
- **Files:** a separate web project, or `admin/` (**new**). Modify backend roles and rules.
- **Functionality:** staff sign in, view and filter requests, change status and enter the collected weight.
- **Steps:** 1) Add a staff role that users cannot give themselves. 2) Build the list and detail pages. 3) Record who changed what and when. 4) Create confirmed waste entries on collection.
- **Depends on:** 42, 12 (D5).
- **Testing:** access tests with a normal account; a complete request from app to collection.
- **Acceptance:** staff can complete a request, the user sees the new status and weight, and a normal user is refused.

### 44 Offline behaviour
Roadmap 4.9 · P2 · 8 h
- **Files:** **new** `lib/core/storage/cache_store.dart`, `offline_banner.dart` in `lib/app/widgets/`. Modify the remote repositories.
- **Functionality:** the last data stays visible offline, and changes fail clearly.
- **Steps:** 1) Cache categories, prices, totals and requests per user. 2) Show a banner with the time of the last update. 3) Offer retry. 4) Delete the cache on logout.
- **Depends on:** 40–42.
- **Testing:** start offline with and without cached data; change user.
- **Acceptance:** opening the app in flight mode shows the last data, and no cached data remains after logout.

## Stage 7: Quality

### 45 Loading, empty, error and success states
Roadmap 5.2 · P1 · 6 h · T-34
- **Files:** **new** `state_view.dart` in `lib/app/widgets/`. Modify every page that loads data.
- **Functionality:** the same clear states on every data screen.
- **Steps:** 1) Build one widget for the states from task 15. 2) Apply it. 3) Write helpful messages in both languages.
- **Depends on:** 15, 41, 42.
- **Testing:** a widget test for each state on each data screen.
- **Acceptance:** every error offers a retry, and no technical text reaches the user.

### 46 Responsive layout
Roadmap 5.1 · P1 · 8 h
- **Files:** modify `eco_page_scaffold.dart`, `app_sizes.dart`, `app_bottom_bar.dart` and pages with fixed spacers.
- **Functionality:** comfortable layouts from small phones to tablets.
- **Steps:** 1) Replace the 120–180 px spacers with one header height based on screen size. 2) Limit content width on tablets. 3) Move the bar to `bottomNavigationBar`, which removes the manual bottom spacing.
- **Depends on:** 14, and stages 3–5 finished.
- **Testing:** extend the layout tests to 320, 430 and 800 px widths.
- **Acceptance:** main content is visible without scrolling on a 360×640 phone.

### 47 Accessibility
Roadmap 5.3 · P1 · 8 h · T-24, T-27, T-28
- **Files:** modify `app_bottom_bar.dart`, the shared widgets, pages with icon buttons, ARB files.
- **Functionality:** usable with a screen reader and large text.
- **Steps:** 1) Add labels to the navigation and icon buttons. 2) Make touch targets at least 48 px. 3) Check contrast. 4) Check that back arrows point the right way in Arabic. 5) Test with TalkBack and VoiceOver.
- **Depends on:** 46.
- **Testing:** Flutter's built-in accessibility checks for labels, touch size and contrast; 200% text size.
- **Acceptance:** the checks pass on every page, and a pickup can be requested using only a screen reader.

### 48 Animation
Roadmap 5.4 · P2 · 4 h · T-15, T-45
- **Files:** modify `data_display_page.dart`, splitting out **new** `floating_trees.dart` in its `presentation/widgets/`; `main_shell.dart`.
- **Functionality:** smooth animation that runs only when visible.
- **Steps:** 1) Wrap hidden tabs in `TickerMode`. 2) Use a separate forward-only controller for leaves. 3) Isolate drawing with `RepaintBoundary`. 4) Stop when the system asks for reduced motion.
- **Depends on:** 08.
- **Testing:** a widget test that no animation runs on a hidden tab or with reduced motion.
- **Acceptance:** leaves only fall, and other tabs cause no continuous redrawing.

### 49 Naming and consistency
Roadmap 5.6 · P2 · 6 h
- **Files:** modify `app_bottom_bar.dart`, ARB files; rename `lib/features/shopping/` to match its purpose; page headers.
- **Functionality:** names match what each screen does.
- **Steps:** 1) Rename "Shopping" to "Pickup", with a suitable icon. 2) Add labels under the navigation icons. 3) Use one title style. 4) Hide the Points tab until task 61, or label its values as examples.
- **Depends on:** 46, your approval of the names.
- **Testing:** layout and navigation tests still pass.
- **Acceptance:** the navigation is understandable from its labels alone.

### 50 Images
Roadmap 6.4 · P2 · 6 h · T-43, T-44
- **Files:** modify and delete files in `assets/images/`. Move design mocks to **new** `docs/design/`. Modify `pubspec.yaml` if folders change.
- **Functionality:** smaller app and lower memory use.
- **Steps:** 1) Keep the mocks as documentation. 2) List unused files again and delete them after your approval. 3) Resize icons with 2× and 3× versions. 4) Remove spaces from file names. 5) Merge duplicates.
- **Depends on:** 49.
- **Testing:** a test that every referenced image exists; profiling on a low-end phone; size comparison.
- **Acceptance:** images total under 2 MB (now 6.8 MB) with no visible loss of quality.

### 51 Unit test gaps
Roadmap 6.1 · P1 · 10 h
- **Files:** `test/` and `ci.yml`.
- **Functionality:** reliable coverage of rules and state.
- **Steps:** 1) Measure coverage. 2) Fill gaps in controllers, repositories, validators and calculations. 3) Add a minimum to CI.
- **Depends on:** stage 6.
- **Testing:** change a calculation on purpose and confirm that a test fails.
- **Acceptance:** at least 70% coverage of controllers and repositories, enforced by CI.

### 52 Widget test gaps
Roadmap 6.2 · P1 · 12 h
- **Files:** `test/features/`.
- **Functionality:** each main page tested in its states and both languages.
- **Steps:** 1) List untested pages and states. 2) Add the missing tests.
- **Depends on:** 45–49.
- **Testing:** run the suite three times to detect unstable tests.
- **Acceptance:** every page reachable by the user has at least one success and one failure test, where it can fail.

### 53 Integration tests
Roadmap 6.3 · P1 · 8 h
- **Files:** **new** `integration_test/pickup_journey_test.dart`, `session_test.dart`. Modify `pubspec.yaml`, CI.
- **Functionality:** the main journey is checked automatically.
- **Steps:** 1) Sign up, add waste, request a pickup and view its status. 2) Test logout and restore. 3) Use a test environment that is reset for each run.
- **Depends on:** 42, 52.
- **Testing:** run on an Android emulator and an iOS simulator. iOS needs a Mac or a cloud build service.
- **Acceptance:** both journeys pass on both platforms.

### 54 Security review
Roadmap 6.5 · P1 · 8 h
- **Files:** **new** `docs/SECURITY_REVIEW.md`; fixes where needed.
- **Functionality:** known risks are found and closed before release.
- **Steps:** 1) Try to read and change another user's data. 2) Check token storage and logs. 3) Check server-side validation. 4) Limit sign-in and reset attempts. 5) Scan git history for secrets. 6) Review outdated packages.
- **Depends on:** stage 6.
- **Testing:** a repeatable test for each fixed problem.
- **Acceptance:** no high or medium risk remains open.

### 55 Crash reporting
Roadmap 6.6 · P1 · 4 h
- **Files:** **new** `lib/core/monitoring/crash_reporter.dart`. Modify `main.dart`, `pubspec.yaml`, privacy text.
- **Functionality:** crashes in released versions are visible to the team.
- **Steps:** 1) Capture Flutter and background errors. 2) Remove personal data. 3) Turn it off in development. 4) Mention it in the privacy policy.
- **Depends on:** 38, approval of the package.
- **Testing:** a deliberate crash in a test build.
- **Acceptance:** the crash appears with a readable stack trace and no personal data.

## Stage 8: Release

### 56 App identity
Roadmap 7.1 · P1 · 5 h · T-41
- **Files:** modify `build.gradle.kts`, `AndroidManifest.xml`, Android and iOS icons and launch screens, `Info.plist`, `project.pbxproj`, `pubspec.yaml`. Delete unused platform folders.
- **Functionality:** the final name, icon and app ID.
- **Steps:** 1) Confirm the ID, which cannot change after publishing. 2) Create icons. 3) Match the native launch screen to the splash. 4) Delete platforms not chosen in D7, after approval.
- **Depends on:** 12 (D7), final artwork.
- **Testing:** install on Android and iOS and check the name, icon and launch.
- **Acceptance:** "eco_app_front" and the Flutter logo are not visible to the user.

### 57 Signing and build environments
Roadmap 7.2 · P0 · 6 h · T-05
- **Files:** modify `android/app/build.gradle.kts`, iOS project settings. **New** `android/key.properties` (never committed), release build workflow.
- **Functionality:** signed production builds, separate from development ones.
- **Steps:** 1) You create and safely back up the keystore. 2) Load it from `key.properties`. 3) Set up development and production versions. 4) Set up iOS signing. 5) Put secrets in the CI secret store.
- **Depends on:** 56, store developer accounts, a Mac or cloud service for iOS.
- **Testing:** check the signature; install both versions on one phone.
- **Acceptance:** Google Play and TestFlight accept the builds, and git contains no keys.

### 58 Store requirements and account deletion
Roadmap 7.3 · P0 · 8 h · F-11
- **Files:** modify `settings_page.dart`, `auth_repository.dart` and its implementations, backend functions. **New** `docs/store/` (texts and answers).
- **Functionality:** users can delete their account, and both listings are complete.
- **Steps:** 1) Add deletion with confirmation and renewed sign-in. 2) Delete or anonymise data on the server. 3) Publish the policy and a deletion page online. 4) Complete the data-safety forms. 5) Prepare texts and screenshots in both languages.
- **Depends on:** 39, 36, reviewed legal text.
- **Testing:** delete a test account and check the server; try to sign in again.
- **Acceptance:** no personal data remains except what must be kept by law, and the forms match actual behaviour.

### 59 Documentation
Roadmap 7.4 · P2 · 3 h
- **Files:** rewrite `README.md`. **New** `CHANGELOG.md`, `docs/RELEASE.md`. Delete `docs/diff_color_guide.md` after approval.
- **Functionality:** a new developer can start without help.
- **Steps:** 1) Describe setup, commands, structure and environments. 2) Describe the release steps and version numbers.
- **Depends on:** 57.
- **Testing:** someone else follows the README on a clean computer.
- **Acceptance:** they can run the app and the tests within an hour.

### 60 Beta and release
Roadmap 7.5 · P1 · 10 h
- **Files:** release workflow, version in `pubspec.yaml`, `CHANGELOG.md`.
- **Functionality:** a controlled public release.
- **Steps:** 1) Release to internal testers. 2) Collect feedback for at least a week. 3) Fix blocking problems. 4) Submit for review. 5) Release to a small share of Android users first, then everyone.
- **Depends on:** 01–59.
- **Testing:** a full manual test of the store build on real phones, with your approval of the result.
- **Acceptance:** no blocking problem for a week, both listings approved, and a plan exists to stop the rollout.

## Stage 9: Later features

Plan these in more detail after the first release, using real feedback.

### 61 Points screen
Roadmap 3.4 · P2 · 8 h · F-12, T-14
- **Files:** **new** data, domain and controller files in `lib/features/points_collection/`. Modify `points_collection_page.dart`.
- **Functionality:** real balance, progress and history.
- **Steps:** 1) Model the rule from D4. 2) Connect the page. 3) Make bars show real progress. 4) Remove Rank unless it has a meaning.
- **Depends on:** 28, 12 (D4).
- **Testing:** unit tests for the rule and level limits; widget tests for zero and full progress.
- **Acceptance:** every number can be explained from the history.

### 62 Points on the server
Roadmap 4.7 · P2 · 8 h · F-12
- **Files:** backend functions and rules. **New** `remote_points_repository.dart`.
- **Functionality:** points are given once for each confirmed collection.
- **Steps:** 1) Award points when staff confirm the weight. 2) Keep a permanent record of changes. 3) Block writing from the app.
- **Depends on:** 43, 61.
- **Testing:** repeated confirmation, a corrected weight, and a write attempt from the app.
- **Acceptance:** confirming twice awards points once, and the app cannot change the balance.

### 63 Monthly totals
Roadmap 3.5 · P2 · 6 h · F-13
- **Files:** **new** `monthly_totals_page.dart` in `lib/features/total_waste/presentation/pages/`. Modify the controller, repository and `total_waste_page.dart`.
- **Functionality:** weight and income per month, following `total_month_full.png`.
- **Steps:** 1) Group entries by month. 2) Build the page. 3) Add a year filter.
- **Depends on:** 41.
- **Testing:** unit tests for month limits, time zones and empty months.
- **Acceptance:** the months add up to the yearly total.

### 64 Notification inbox
Roadmap 3.7 · P2 · 6 h · F-14
- **Files:** **new** `lib/features/notifications/`. Modify `shopping_page.dart`, `points_collection_page.dart`, `router.dart`.
- **Functionality:** a list with read state, opened from the bell icons.
- **Steps:** 1) Model and repository. 2) List page. 3) Show the bells again, with an unread count. 4) Open the related request on tap.
- **Depends on:** 42.
- **Testing:** widget tests for unread, read and empty states.
- **Acceptance:** tapping a notification opens the correct request.

### 65 Push notifications
Roadmap 4.8 · P2 · 10 h · F-14
- **Files:** Android and iOS configuration, backend functions, `settings_page.dart`. **New** `lib/core/notifications/push_service.dart`.
- **Functionality:** a message when a pickup status changes.
- **Steps:** 1) Set up both platforms. 2) Ask for permission after the first request, not at launch. 3) Send on status changes in the user's language. 4) Respect the setting. 5) Remove the device on logout.
- **Depends on:** 64, 43, an Apple developer account.
- **Testing:** app open, in the background and closed; permission refused; after logout.
- **Acceptance:** one message per change, and none after logout or opting out.

### 66 Map
Roadmap 5.5 · P2 · 10 h · F-17
- **Files:** **new** `pick_location_page.dart` in `lib/features/pickup/presentation/pages/`. Modify `pickup_form_page.dart`, `address.dart`, `pubspec.yaml`, platform configuration.
- **Functionality:** choose the pickup point on a map, or type the address.
- **Steps:** 1) Choose a provider and check its price. 2) Restrict the key to the app. 3) Build the picker. 4) Handle refused location permission.
- **Depends on:** 31, a provider account, approval of the package.
- **Testing:** permission allowed, refused and permanently refused; location off.
- **Acceptance:** a request can be completed without location permission.

### 67 News and sorting tips
Roadmap 3.9 · P3 · 5 h · F-18
- **Files:** **new** `lib/features/news/`. Modify `sections_page.dart`, `categories_page.dart`.
- **Functionality:** readable articles, and a sorting tip for each category.
- **Steps:** 1) Model and repository. 2) List and detail pages. 3) Link tips from Categories.
- **Depends on:** 38, written content in both languages.
- **Testing:** widget tests for the list, detail and missing translation.
- **Acceptance:** each News tile opens its article, and each category has a tip.

### 68 Scanning
Roadmap 3.8 · P3 · 16 h · F-19
- **Files:** **new** `lib/features/scan/`. Modify `data_display_page.dart`, `categories_page.dart`, `pubspec.yaml`, platform permissions.
- **Functionality:** scan a barcode or QR code to preselect the material.
- **Steps:** 1) Confirm what the codes mean and where the data comes from. 2) Build the scanner. 3) Open the Add Waste form with the result. 4) Offer manual entry for unknown codes.
- **Depends on:** 12 (D6), 27, approval of the package.
- **Testing:** known and unknown codes, refused camera permission, poor light.
- **Acceptance:** every scan ends in a filled form or a clear path to manual entry.

---

## 4. Approval points

I would stop and ask you at these moments:

| When | What needs your approval |
|---|---|
| Before 01 | Commit name and email, and whether and where to push |
| Before 11, 50, 56, 59 | Each list of files to delete |
| Before 16, 36, 38, 39, 55, 65, 66, 68 | Each new package |
| Before 19 | Decisions D1–D5 |
| Before 37 | Creating backend accounts and any cost |
| Before 57 | Keystore and store accounts, which you create and own |
| Before 60 | Public release |
| After each stage | A short review before the next stage begins |

## 5. Main risks

| Risk | Effect | How the plan reduces it |
|---|---|---|
| Work is not backed up | Loss of most of the app | Task 01 comes first |
| Backend choice is delayed | Stage 6 cannot start | Interfaces and mocks keep stages 3–5 moving after task 19 |
| Payment meaning is unclear | Wrong flow is built | D2 is required before task 35; cash comes first |
| No staff process | Requests are never handled | D5 is decided early; task 43 is part of the first release |
| No Mac | iOS cannot be built or tested | Choose a Mac or cloud build service before task 53 |
| Missing content and legal text | Release is delayed | Start collecting texts during stage 2 |
