# AI Usage Log

This file records the prompts used while building `notice_board` ("Notice 101"), one by one.

---

## Prompt 1

**Tool / Assistant:** Antigravity

**Prompt:**
> Build a Flutter project named `notice_board` ("Notice 101"): a small notice board on a single screen. Students see notices, unread ones stand out, and tapping a notice opens it in place (the card expands to show the full text) and marks it read straight away. A failed save must roll back kindly. Finishing the core well matters more than starting everything. Do not add anything beyond what is listed here.
>
> - Stack: Latest stable Flutter, Dart 3, `flutter_riverpod` with `riverpod_annotation` codegen, `go_router`, `dio`, `freezed`, `easy_localization` (EN & BN), light/dark theme tokens, mock data only, `features/<name>/{data,domain,presentation}` with zero data imports in screens, `flutter analyze` clean, formatter page width 170 and max line length < 170.
> - Core features: single screen, All/Unread filter chips + unread count badge, in-place expansion + optimistic mark-as-read, optimistic Mark all read, friendly rollback snackbar with RETRY, double-tap protection, pull to refresh, 5-second loading skeletons, Empty state ("No notices yet"), Unread empty state ("You're all caught up"), Error state when offline with Retry, persisted read state across restarts, one-time debug failure switches (no random errors), 12 mock notices (5 exact + 7 more in EN & BN).
> - Bonus features: Category filter chips (Exams, Classes), swipe to mark read/unread with undo, attachment chip when a notice has a link.
> - Git workflow: feature branches from `develop`, pushed to remote, merged directly into `develop` (never commit/merge into `main`), unit tests only, clean analyze and format before every commit.

**Outcome:**
- Configured project dependencies, `analysis_options.yaml` (`page_width: 170`), light/dark theme extensions, EN/BN localization assets, and 12-notice mock JSON on `feature/project-setup`.
- Implemented domain entities/contracts, Dio mock adapter (`MockNoticeDioAdapter`), SharedPreferences persistence, `NoticeRepositoryImpl`, and 12 unit tests on `feature/notices-data-domain`.
- Implemented `NoticesController` (Riverpod 3 codegen), `NoticesScreen`, expandable `NoticeCard`, shimmer `NoticeSkeletonList`, Empty/Unread-Empty/Error views, debug/language sheet, `GoRouter`, and 6 controller unit tests on `feature/notices-presentation`.
- Added bonus category chips (`Exams`, `Classes`), horizontal swipe to mark read/unread with undo, attachment link chips, and 2 additional controller unit tests on `feature/notices-bonus`.
- Added `README.md` and this `AI_USAGE_LOG.md` on `feature/docs-and-readme`.

---

## Prompt 2

**Tool / Assistant:** Antigravity

**Prompt:**
> Shared Gradle build error: `Your project's Android Gradle Plugin version (Android Gradle Plugin version 9.1.0) is lower than Flutter's minimum supported version of Android Gradle Plugin version 9.1.1. Please upgrade your Android Gradle Plugin version.`

**Outcome:**
- Upgraded `com.android.application` from `9.1.0` to `9.1.1` in `android/settings.gradle.kts` on `fix/upgrade-agp-version` and merged into `develop`.

---

## Prompt 3

**Tool / Assistant:** Antigravity

**Prompt:**
> Shared runtime localization warning when switching to `bn`: `A MaterialLocalizations delegate that supports the bn locale was not found` and `A CupertinoLocalizations delegate that supports the bn locale was not found`.

**Outcome:**
- Added `material_ui`'s `GlobalMaterialLocalizations.delegate` and `cupertino_ui`'s `GlobalCupertinoLocalizations.delegate` alongside `...context.localizationDelegates` in `lib/main.dart` on `fix/bn-localization-delegates` and merged into `develop`.

---

## Prompt 4

**Tool / Assistant:** Antigravity

**Prompt:**
> Remove the filter/tune options from the top-right sheet and only keep the language change option (keeping the All/Unread/Exams/Classes filter chips row).

**Outcome:**
- Replaced the top-right `Icons.tune_rounded` button and `NoticeDebugSheet` with `Icons.language_rounded` and `NoticeLanguageSheet` (English / বাংলা only) on `chore/language-only-menu` and merged into `develop`.

---

## Prompt 5

**Tool / Assistant:** Antigravity

**Prompt:**
> Add theme mode change icon in the notice page for light and dark mode.

**Outcome:**
- Added `ThemeModeController` (`theme_mode_provider.dart`), wired `themeMode` in `lib/main.dart`, added a light/dark mode toggle `IconButton` with localized EN/BN tooltips in `NoticesScreen`, and added a unit test on `feature/theme-mode-toggle` merged into `develop`.

---

## Prompt 6

**Tool / Assistant:** Antigravity

**Prompt:**
> Added screenshots in `assets/screenshots`; embed them in `README.md` and update the documentation.

**Outcome:**
- Embedded `shimmer-loading.jpeg`, `notice-page.jpeg`, `unread-empty-page.jpeg`, and `bangla-language.jpeg` in `README.md`, updated the README to reflect the theme toggle, language switcher, AGP 9.1.1, and Flutter 3.50 localization delegates, and merged `docs/add-screenshots-readme` into `develop`.
