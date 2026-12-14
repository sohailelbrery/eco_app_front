# Development Roadmap

Task numbers match [PROJECT_PROGRESS.md](PROJECT_PROGRESS.md). `T-xx` refers to [TECHNICAL_ISSUES.md](TECHNICAL_ISSUES.md), `F-xx` to [MISSING_FEATURES.md](MISSING_FEATURES.md), and D1–D7 to the [open decisions](PROJECT_ANALYSIS.md#8-decisions-needed-from-the-project-owner).

## Overview

| Phase | Goal | Effort | Priority | Depends on |
|---|---|---|---|---|
| 1 | Safe, stable starting point | 31 h | P0–P2 | None |
| 2 | Finish what exists, using mock data | 65 h | P0–P2 | Phase 1 |
| 3 | Build the missing core screens | 79 h | P1–P3 | Phase 2 |
| 4 | Backend and real data | 110–158 h | P0–P2 | D1, phases 2–3 |
| 5 | UI/UX quality | 42 h | P1–P2 | Phase 3 |
| 6 | Testing, speed, security | 48 h | P1–P2 | Phase 4 |
| 7 | Store release | 32 h | P0–P2 | Phase 6 |
| **Total** | | **407–455 h** | | |

That is roughly 68–76 working days for one experienced Flutter developer at 6 productive hours a day. These are planning estimates based on the code, not commitments. They exclude design work, content writing, legal review and store review time. The backend range is wide because D1 and D5 are open.

**How to order the work**

- Start the backend contract (4.1) alongside Phase 2. Leaving all backend thinking until Phase 4 risks rebuilding screens.
- For a smaller first release, leave out 3.4, 3.5, 3.7, 3.8, 3.9, 4.7, 4.8 and 5.5, which saves about 69 hours. Hide the related screens and icons rather than showing placeholders.

## Phase 1: Fix existing bugs and technical issues (31 h)

**Outcome:** the code is backed up, navigation works, and nothing on screen is broken on common phone sizes.

| Task | Subtasks | Effort | Priority | Depends on |
|---|---|---|---|---|
| 1.1 Commit everything | Install git; review `git status`; commit `lib/`, `assets/`, configuration; push; confirm a fresh clone contains it all (T-01) | 1 h | P0 | None |
| 1.2 Baseline | Install Flutter; run `flutter pub get`, `flutter analyze`, `flutter pub outdated`; run on a device; check every Traced and Needs Verification item; replace `intl: any` (T-36, T-39, T-40) | 3 h | P0 | 1.1 |
| 1.3 Back button | One `PopScope` in `MainShell`; ask the menu navigator first, then go Home, then leave the app (T-03, T-06) | 4 h | P0 | 1.2 |
| 1.4 Logout | Use the root navigator (T-02) | 1 h | P0 | 1.2 |
| 1.5 Menu and tab behaviour | Categories back arrow; Menu starts at Sections; tapping the current tab resets it (T-07 to T-09) | 2 h | P1 | 1.3 |
| 1.6 Controller lifetimes | Disposal guard in `TotalWasteController`; remove the 1.1 s minimum; make `TrackRequestsPage` stateful (T-10, T-11) | 2 h | P1 | 1.2 |
| 1.7 Layout | Make Settings, Points and Home scroll; respect the bottom bar everywhere; lock to portrait (T-17 to T-22) | 6 h | P1 | 1.2 |
| 1.8 Arabic tabs and button colours | Directional highlight in Price List; a minimal `ThemeData` with readable button text (T-12, T-23) | 3 h | P1 | 1.2 |
| 1.9 Content | Fix spelling and make mock figures agree (T-16) | 2 h | P2 | 1.1 |
| 1.10 Clean-up | Remove unused files; run `dart format` in its own commit; correct the `l10n.yaml` comment (T-29, T-35, T-42) | 2 h | P2 | 1.1 |
| 1.11 First tests and CI | Widget tests for back, logout and tab behaviour; run analyze and test on every push (T-37) | 5 h | P1 | 1.3–1.5 |

**Done when:**
- [ ] A fresh clone builds and runs.
- [ ] `flutter analyze` reports no issues.
- [ ] Back, logout and tab behaviour pass automated tests.
- [ ] No overflow at 360×640 and 412×915, in English and Arabic.

## Phase 2: Complete unfinished features (65 h)

**Outcome:** existing screens behave like a real app on mock data, behind interfaces that a backend can replace.

| Task | Subtasks | Effort | Priority | Depends on |
|---|---|---|---|---|
| 2.1 Product decisions | Answer D1–D7 in writing | 4 h | P0 | None |
| 2.2 Design system | Fill `core/theme/`; choose an accessible green for text; shared page header, back button, primary button, card and sheet option; replace copies (T-24, T-30) | 8 h | P1 | 1.8 |
| 2.3 App state | Create repositories in `main.dart` with Provider; add a shared result and error type; stop building mocks in widgets (T-31, T-46) | 6 h | P1 | 1.6 |
| 2.4 Auth screens | `AuthRepository` with a mock; `SessionController`; validated sign-in; sign-up; password reset; route guard; session check on splash (F-02, T-04) | 10 h | P0 | 2.2, 2.3 |
| 2.5 Categories and waste entry | Connect `CategoriesPage` to its controller; build the entry form; hide Scan (F-03, T-32) | 10 h | P1 | 2.3 |
| 2.6 Totals | Share one controller between Home and Total Waste; visible view switch; working delete; empty state (F-07, T-09) | 8 h | P1 | 2.3, 2.5 |
| 2.7 Saved preferences | Store language, onboarding seen and notification choice (T-26) | 4 h | P2 | 2.3 |
| 2.8 Localisation | Move all text to ARB; remove `isAr` checks; check every screen right to left (F-09, T-25) | 10 h | P1 | 2.2 |
| 2.9 Support and privacy | Phone and email links; remove Chat; real FAQ and privacy text (F-11, F-16) | 5 h | P2 | Content from owner |

**Done when:**
- [ ] No visible button does nothing or says "coming soon".
- [ ] A waste entry added by the user changes Home and Total Waste consistently.
- [ ] Every screen is complete in both languages, and the choice survives a restart.
- [ ] No page file creates a mock data source.

## Phase 3: Implement missing core functionality (79 h)

**Outcome:** the full user journey can be completed against mock data.

| Task | Subtasks | Effort | Priority | Depends on |
|---|---|---|---|---|
| 3.1 Pickup request | Entity, repository, form, validation, submission states, confirmation with number; prevent duplicates (F-04, T-13) | 14 h | P1 | 2.3, 2.5 |
| 3.2 My requests | List, detail, status timeline, cancel; replace ID-only tracking (F-05) | 10 h | P1 | 3.1 |
| 3.3 Payment choice | Cash on the request; remove the fake card (F-15) | 6 h | P2 | 3.1, D2 |
| 3.4 Points | Earning rule, history, real progress (F-12, T-14) | 8 h | P2 | 2.6, D4 |
| 3.5 Monthly totals | Add dates to entries; build the screen from `total_month_full.png` (F-13) | 6 h | P2 | 2.6 |
| 3.6 Profile | View and edit details and addresses; show the user on Home and Points (F-10) | 8 h | P1 | 2.4 |
| 3.7 Notification inbox | List, read state, connect the bell icons (F-14) | 6 h | P2 | 3.2 |
| 3.8 Scanning | Only if D6 calls for barcode or QR codes (F-19) | 16 h | P3 | 2.5, D6 |
| 3.9 News | Detail page and sorting tips (F-18) | 5 h | P3 | Content from owner |

**Done when:**
- [ ] A user can sign up, record waste, request a pickup and follow its status.
- [ ] Leaving and reopening a screen never shows conflicting data.
- [ ] Each new repository and controller has unit tests.

## Phase 4: Backend and database integration (110–158 h)

**Outcome:** real accounts and real data, with staff able to act on requests.

| Task | Subtasks | Effort | Priority | Depends on |
|---|---|---|---|---|
| 4.1 Data model and contract | Users, addresses, categories, prices, entries, requests, status history, points; access rules. Can start during Phase 2 | 10 h | P0 | D1–D5 |
| 4.2 Backend setup | Development and production environments, schema, access rules, backups. Lower figure: hosted platform; higher: custom server | 16–40 h | P0 | 4.1 |
| 4.3 App connection | Client or SDK, configuration per environment, timeouts, error mapping, `INTERNET` permission (T-38) | 8 h | P0 | 4.2, 2.3 |
| 4.4 Real authentication | Sign-up, sign-in, reset, secure token storage, refresh, logout (F-02) | 12 h | P0 | 4.3, 2.4 |
| 4.5 Waste, categories, prices | Replace mocks; numeric prices with currency; server-side totals (F-03, F-07, F-08, T-33) | 10 h | P1 | 4.4 |
| 4.6 Pickup requests | Create, list, cancel, status updates (F-04, F-05) | 12 h | P1 | 4.4, 3.2 |
| 4.7 Points on the server | Award points from confirmed weight; block changes from the app | 8 h | P2 | 4.6, 3.4 |
| 4.8 Push notifications | Setup for both platforms, permission request, status-change messages (F-14) | 10 h | P2 | 4.6, 3.7 |
| 4.9 Offline behaviour | Cache last data; clear message and retry when offline | 8 h | P2 | 4.5, 4.6 |
| 4.10 Staff tool | Sign-in, request list, status change, collected weight (F-06) | 16–40 h | P1 | 4.6, D5 |

**Done when:**
- [ ] No mock data source is used in a release build.
- [ ] One user cannot read or change another user's data, proven by a test.
- [ ] A request made in the app can be completed by staff, and the user sees the change.
- [ ] A release build works on a real device with a real network.

## Phase 5: UI/UX improvements (42 h)

**Outcome:** consistent, readable and usable on all supported phones.

| Task | Subtasks | Effort | Priority | Depends on |
|---|---|---|---|---|
| 5.1 Responsive layout | Replace fixed 120–180 px spacers; test small, large and tablet sizes | 8 h | P1 | 2.2 |
| 5.2 Screen states | Shared loading, empty, error-with-retry and success components (T-34) | 6 h | P1 | 2.3 |
| 5.3 Accessibility | Labels on icons and navigation; 48 px targets; contrast; 200% text size; screen-reader pass (T-24, T-27, T-28) | 8 h | P1 | 2.2 |
| 5.4 Animation | Pause on hidden tabs; respect reduced motion; make leaves fall (T-15, T-45) | 4 h | P2 | 1.7 |
| 5.5 Map | Choose the pickup point, with typed address as the alternative (F-17) | 10 h | P2 | 3.1 |
| 5.6 Naming and consistency | Rename "Shopping"; labels under navigation icons; one title style | 6 h | P2 | 2.2 |

**Done when:**
- [ ] All screens pass at 320–430 px width and at 200% text size.
- [ ] Every data screen has all four states.
- [ ] Text contrast meets WCAG AA.

## Phase 6: Testing, optimisation and security (48 h)

**Outcome:** evidence that the app is reliable and safe to release.

| Task | Subtasks | Effort | Priority | Depends on |
|---|---|---|---|---|
| 6.1 Unit tests | Controllers, repositories, validation, price and points rules | 10 h | P1 | Phase 4 |
| 6.2 Widget tests | Main screens in all states, in both languages | 12 h | P1 | Phase 5 |
| 6.3 Integration tests | Sign-up to pickup; logout and session restore | 8 h | P1 | Phase 4 |
| 6.4 Performance and images | Resize icons, remove unused images, profile on a low-end phone (T-43, T-44) | 6 h | P2 | Phase 5 |
| 6.5 Security review | Access rules, token storage, input validation, dependency check, logs free of personal data | 8 h | P1 | Phase 4 |
| 6.6 Crash reporting | Crash and error reporting with user consent where needed | 4 h | P1 | 4.3 |

**Done when:**
- [ ] CI passes, with at least 70% coverage of controllers and repositories.
- [ ] The main journey passes automatically on Android and iOS.
- [ ] No open P0 or P1 issue remains.

## Phase 7: Final production preparation (32 h)

**Outcome:** the app is available to users.

| Task | Subtasks | Effort | Priority | Depends on |
|---|---|---|---|---|
| 7.1 Identity | Final app ID, name, icons and splash; remove unused platform folders (T-41, D7) | 5 h | P1 | D7 |
| 7.2 Signing and environments | Release keystore stored safely; iOS certificates; development and production builds (T-05) | 6 h | P0 | 7.1 |
| 7.3 Store requirements | Public privacy policy, data-safety forms, account deletion, screenshots and descriptions in both languages (F-11) | 8 h | P0 | 4.4, 2.9 |
| 7.4 Documentation | Real README, setup guide, changelog and versioning | 3 h | P2 | None |
| 7.5 Beta and release | Automated builds, internal testing, fixes, staged rollout | 10 h | P1 | All above |

**Done when:**
- [ ] A signed release build passes a full manual test on real devices.
- [ ] Beta testers report no blocking issue for one week.
- [ ] Both store listings are approved.
