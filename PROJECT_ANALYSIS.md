# Project Analysis: Eco Recycle (`eco_app_front`)

Audit date: 13 December 2026. No existing file was changed during the audit.

Related documents: [TECHNICAL_ISSUES.md](TECHNICAL_ISSUES.md) (issues, `T-xx`), [MISSING_FEATURES.md](MISSING_FEATURES.md) (features, `F-xx`), [DEVELOPMENT_ROADMAP.md](DEVELOPMENT_ROADMAP.md) (tasks, `1.1` etc.), [PROJECT_PROGRESS.md](PROJECT_PROGRESS.md) (checklist).

## 1. Summary

The project is a **clickable UI prototype** of a consumer recycling app. It has a distinct visual design and compiles, but it has no real functionality behind the screens.

- There is no backend, no network code, no database, no local storage and no authentication.
- All figures shown to the user are hard-coded, either in widgets or in mock data sources.
- No user action creates, changes or deletes any data. The only working state changes are language selection, price sorting, and selecting a payment card or switch that is then forgotten.
- There are no tests.

Three problems need attention before any feature work:

1. **Most of the app is not in version control.** The last commit (December 2025) contains 13 files under `lib/`. The folder now has 56 Dart files. None of the 102 images has ever been added to git (T-01).
2. **Logout does not log out.** It lands on the Sections page (T-02).
3. **The Android back button on the Home tab appears to freeze the app** (T-03; found by tracing the code, still to be reproduced on a device).

## 2. How this was assessed

| Check | Result |
|---|---|
| Source reading | All hand-written Dart files in `lib/`, plus the Android, iOS and web configuration |
| Syntax check (`dart format --output=none`) | All 56 files parse |
| Compilation | Not run. The Flutter SDK is not installed on this machine. A debug APK in `build/` was produced on 28 April 2026, after the last source edit, so the current code did compile then |
| `flutter analyze` | **Needs Verification** (no Flutter SDK) |
| Running the app | **Needs Verification**. Layout and runtime findings come from reading code and calculating sizes |
| Git state | Read directly from the `.git` files, because git is not on the PATH |

## 3. Purpose and user flow

The app lets a household record recyclable waste, see weight, income and CO₂ saved, earn points, check material prices and request a pickup. The sample profile is in Cairo, and the interface is meant to support English and Arabic.

```text
Splash (2 s) -> Get Started -> Sign In (any input accepted) -> MainShell
  Tab 0  Home          impact card, Add Waste, Request Pickup
  Tab 1  Points        total / rank / profit
  Tab 2  Total Waste   collected totals  |  My recycled waste
  Tab 3  Shopping      "Pick up" -> Order pickup -> Confirmation
  Tab 4  Menu          Sections -> Payment Methods, Categories, Services, Settings, Price List
                       Services -> Customer Support, FAQ, Track Requests
```

Unused images in `assets/images/` are full-screen design mocks. They show the intended scope more clearly than the code does: `total_month_full.png` is a "Total kg per month" screen that does not exist in the app, and `points_12.png` and `unknown_01.png` show a profile header with avatar and city on Points and Home.

## 4. Technology

| Area | Current state |
|---|---|
| Flutter / Dart | Last resolved with Flutter 3.38.5 and Dart 3.10.4; constraint `^3.10.4` |
| State management | `provider` (locked at 6.1.5+1) with `ChangeNotifier` |
| Localisation | `flutter_localizations`, `intl: any` (locked at 0.20.2), ARB files for `en` and `ar` with 18 keys |
| Navigation | Navigator 1.0 with named routes, plus nested navigators in two tabs |
| API, database, local storage, auth | None |
| Maps, camera, notifications, payments | None |
| Tests, CI | None. There is no `test/` folder |
| Platforms | Android, iOS, web, Windows, macOS and Linux folders, all essentially the default template |

## 5. Architecture

```text
lib/
  main.dart, app/        bootstrap, router, shell, bottom bar, header
  core/theme/            four EMPTY files
  features/<name>/       data / domain / presentation
  gen_l10n/              generated localisations (used)
  l10n/                  ARB files + a stale second copy of the generated code
```

The intended pattern is feature-first clean architecture: page → controller → repository interface → data source. **Only `total_waste` follows it end to end.** It is a sound template for the rest.

| Feature folder | Actual structure |
|---|---|
| `total_waste` | Complete layers, mock data source, controller built inside the widget |
| `categories` | Has all layers, but `CategoriesPage` ignores them and hard-codes its own list |
| `points` | Duplicate of `total_waste` without an interface; unused |
| All others | A single page file with hard-coded content |

### Assessment

| Quality | Rating | Reason |
|---|---|---|
| Structure | Fair | Good folder convention, followed by one feature |
| Maintainability | Weak | No shared theme: 124 inline colour values in hand-written code, the brand green repeated 46 times, the wave header 17 times, and the round back button reimplemented in 6 files |
| Scalability | Weak | No app-level dependency setup, session state or error model; tabs cannot share data |
| Testability | Weak | No tests, and the mock is constructed inside `TotalWastePage.build` |
| Performance | Fair | Small app, but with oversized images and animations that never pause |
| Production readiness | Not ready | See sections 1 and 6 |

### Unused code

These files are not reached by the running app:

- `lib/features/points/` (all 5 files)
- `lib/features/services/presentation/pages/categories_page.dart`, a second class also named `CategoriesPage`
- `lib/features/data_flow/presentation/pages/data_flow_shell.dart`
- `CategoriesController` and the `categories` data and domain layers. Keep these and connect them (task 2.5)
- `lib/l10n/l10n_ext.dart` and `lib/l10n/app_localizations*.dart`
- Empty files: `lib/core/theme/*.dart` and `lib/app/widgets/eco_page.dart`

## 6. Implementation status

| Feature | Status | Evidence |
|---|---|---|
| Splash and Get Started | Working | `SplashPage`, `GetStartedPage`; shown on every launch |
| FAQ | Working (static) | `FaqPage`: 3 fixed English questions |
| Tab and menu navigation | Implemented, with bugs | T-03, T-06 to T-09 |
| Logout | Implemented, with bugs | T-02 |
| Language switching | Partial | Works at runtime; not saved, and most screens are English only |
| Total waste collected | Partial | Full layering and loading state over mock data |
| My recycled waste | Partial | Mock list; the delete button does nothing |
| Categories | Partial | Grid works; both actions end in a "not ready" message |
| Price list | Partial | Sorting works; 5 fixed prices, none for wood |
| Sign in | UI only | The button opens the app without reading either field |
| Home impact figures | UI only | Literals in `_ImpactCard` |
| Add Waste | UI only | Scan shows a message; Manual only opens Categories |
| Points, rank, profit | UI only | Fixed name "Mayar Mostafa", 43%, and "4 / 5" three times |
| Pickup order and confirmation | UI only | Fixed day, hours and address; nothing is sent |
| Payment methods | UI only | Selection is lost; "Add" and "Continue" do nothing |
| Track requests | UI only | "Tracking coming soon" |
| Customer support | UI only | Chat, Call and Email show "coming soon" |
| Notification settings | UI only | The switch resets each time it opens; bell icons do nothing |
| Privacy policy | UI only | Placeholder text |
| News | UI only | Two fixed tiles with empty tap handlers |
| Sign-up, password reset, profile | Missing | Links are dead; no screens |
| Waste entry form and scanning | Missing | No form, camera or barcode code |
| Monthly totals | Missing | Design mock only |
| Request history and status | Missing | No request entity |
| Map | Missing | A grey box with an icon in `AgentFollowUpPage` |
| Backend and persistence | Missing | No related dependency or code |

Totals: 2 working, 2 with bugs, 5 partial, 11 UI only, 6 missing.

### Relevance of other recycling features

| Feature | Relevance |
|---|---|
| Pickup scheduling and tracking, waste history, prices, points | **Core**: already present in the interface |
| Profile, notifications, monthly statistics, educational content | **Relevant**: indicated by mocks, icons or the News section |
| Staff tool to process pickup requests | **Needed in some form**, or requests have nobody to act on them. Nothing in this repository covers it |
| Nearby recycling centres | **No evidence in the project.** Optional; a product decision |
| Product shop | **Unclear.** The tab is called "Shopping" but only offers pickup |

## 7. UI/UX evaluation

| Screen | Main findings |
|---|---|
| Splash, Get Started | Text is English only and partly baked into an image |
| Sign In | "SING IN" typo, no validation or feedback, dead links, 22 px checkbox target |
| Home | Labels in the impact card are likely to truncate on phones; content cannot scroll; leaves float upwards half the time |
| Points | Overflows on short screens; progress bars are always full |
| Total Waste | Best screen for loading states; no visible way to switch between its two views; "point" and "present" look like tabs but are not |
| Shopping, Order, Confirmation | Name does not match purpose; nothing can be edited; "Back" returns to the Confirm button |
| Payment Methods | Shows a fake card ending 4242; buttons do nothing |
| Categories | Clear and bilingual, but the back arrow does nothing when opened from Home |
| Services, Support, FAQ, Track | English only; FAQ list can end behind the bottom bar |
| Settings | Not scrollable; Logout can sit behind the bottom bar; the notification sheet's OK button is covered by it |
| Price List | Selected-tab highlight is on the wrong side in Arabic |

Across the app:

- **Consistency:** there is no app theme, so most buttons fall back to Flutter's default purple text on the brand green. Page titles range from 16 to 44 px.
- **Responsiveness:** fixed spacers of 120–180 px on many screens and several non-scrolling pages. Landscape is not handled or disabled.
- **Accessibility:** no semantic labels, including on the five image-only navigation buttons. White text on the brand green has a contrast ratio of about 2.5:1 (the WCAG AA minimum is 4.5:1).
- **States:** only Total Waste has loading and error states, and its error has no retry. No screen has an empty state.
- **Feedback:** the only success message, "Order confirmed", is shown although nothing was sent.

## 8. Decisions needed from the project owner

These cannot be answered from the code and affect the roadmap:

| ID | Question | Recommendation |
|---|---|---|
| D1 | Which backend: existing API, custom server, or a hosted platform such as Firebase or Supabase? | A hosted platform, unless an API already exists |
| D2 | Does the app pay users, charge them, or both? Screens show income, but also "Pay on pickup" | Decide before any payment work; start with cash |
| D3 | Currency: prices are in `$`, the sample user is in Cairo | EGP, if Egypt is the market |
| D4 | What do points, rank and profit mean, and can points be redeemed? | Define one simple earning rule first |
| D5 | Who processes pickups, and with what tool? | A minimal staff web page |
| D6 | What should "Scan" recognise: a barcode, a QR code, or the material itself? | Hide Scan for the first release |
| D7 | Which platforms will launch? | Android and iOS only |
