# Notice 101 (`notice_board`)

A calm, single-screen Flutter notice board for students. Unread notices stand out immediately without relying on colour alone (bold title, `New` badge, crisp surface), read notices fade back, tapping a notice expands it in place and marks it read optimistically, and failed saves roll back kindly with a retry action.

## Screenshots

| Loading (5s Shimmer) | Notices Screen | Unread Empty State | Bangla (`বাংলা`) Locale |
| :---: | :---: | :---: | :---: |
| <img src="assets/screenshots/shimmer-loading.jpeg" width="220" alt="Loading shimmer skeletons" /> | <img src="assets/screenshots/notice-page.jpeg" width="220" alt="Notices list screen" /> | <img src="assets/screenshots/unread-empty-page.jpeg" width="220" alt="Unread empty state" /> | <img src="assets/screenshots/bangla-language.jpeg" width="220" alt="Bangla localized notices screen" /> |

## How to Run

### Prerequisites
- Flutter stable (tested on **Flutter 3.50.2 / Dart 3.14.2**, Android Gradle Plugin **9.1.1**)

### Steps
```bash
flutter pub get
dart run build_runner build
flutter run
```

### Verification Commands
```bash
dart format .
flutter analyze
flutter test
```

### How to Test Each State & Feature
- **Loading (5-second skeletons):** Launch the app or pull to refresh. `kMockApiDelay` in `lib/features/notices/data/datasources/mock_notice_dio_adapter.dart` defaults to `Duration(seconds: 5)` so the 5 animated skeleton rows stay visible for 5 seconds.
- **Empty state (`No notices yet`):** In `lib/features/notices/data/datasources/mock_notice_dio_adapter.dart`, inside `_handleGetNotices`, comment out `final payloadNotices = ...` and uncomment `final payloadNotices = <Map<String, dynamic>>[];`.
- **Unread empty state (`You're all caught up`):** Tap **Mark all read** and switch to the **Unread** filter chip.
- **Error state (`Couldn't load notices`) & Retry:** Turn off Wi-Fi/mobile data, then pull to refresh or restart. Reconnect and tap **Retry**.
- **Optimistic rollback (`Couldn't mark as read` + `RETRY`):** `MockNoticeDioAdapter` exposes deterministic one-time switches (`failNextLoad`, `failNextSave`) verified in unit tests and accessible via `noticeDebugControlsProvider` (zero random errors).
- **Persistence across restarts:** Mark a notice read, kill and relaunch the app — the read flag survives via `SharedPreferences` and hydrates the mock API's in-memory state.
- **Light / Dark mode:** Tap the sun/moon icon in the AppBar (`ThemeModeController`), or rely on the system default (`ThemeMode.system`).
- **Bangla / English:** Tap the globe icon in the AppBar to switch between `English` and `বাংলা` (`NoticeLanguageSheet`).

## Architecture & Key Decisions

- **Feature-first Clean Architecture (`lib/features/notices/{data,domain,presentation}`):**
  - `domain/` defines immutable Freezed `Notice` entities, `NoticeCategory`, `NoticeFilter`, `NoticeRepository`, `NoticeDebugControls`, and abstract Riverpod providers.
  - `data/` implements `MockNoticeDioAdapter` (a custom Dio `HttpClientAdapter`), `NoticeDto`, `SharedPrefsNoticeLocalStorage`, `ConnectivityPlusChecker`, and `NoticeRepositoryImpl`.
  - `presentation/` imports **only** `domain/` and `core/` — never `data/`. Concrete dependencies are wired once in `lib/main.dart` via `ProviderScope.overrides`.
- **Single-constant Dio Mock Adapter:**
  - Handles `GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, `POST /notices/{id}/unread`, and `POST /notices/read-all` with in-memory state and a single `kMockApiDelay` constant.
  - Uses `connectivity_plus` so turning off the device's internet triggers the real Error state and Retry works after reconnecting.
  - Deterministic one-time failure flags (`failNextLoad`, `failNextSave`) instead of random errors.
- **Optimistic UI & Double-Tap Protection:**
  - `NoticesController` (Riverpod 3 `@Riverpod` codegen with auto-retry disabled so error states are explicit) tracks `inFlightNoticeIds` and `isMarkingAllRead` to block duplicate taps.
  - Rollbacks restore only the exact affected notice(s) and emit a typed `NoticeFeedback` event consumed once by `ref.listen` — raw errors are never exposed.
- **Bonus Features Included:**
  - `Exams` and `Classes` category filter chips alongside `All` and `Unread`.
  - Horizontal swipe to mark notices read or unread with an `UNDO` snackbar.
  - Attachment link chips (`ActionChip` + `url_launcher`) on notices that include an `attachment_url`.
- **Theme, Localization & Formatting:**
  - All colours and spacing live in `ThemeExtension`s (`NoticeColors`, `AppSpacing`) in `lib/core/theme/` for both light and dark modes, with an in-app `ThemeModeController` toggle in the AppBar.
  - Every user-visible string lives in `assets/translations/en.json` and `assets/translations/bn.json` via `easy_localization`, including Bangla numeral formatting.
  - Uses `package:material_ui/material_ui.dart` and registers `material_ui`'s `GlobalMaterialLocalizations.delegate` and `cupertino_ui`'s `GlobalCupertinoLocalizations.delegate` so `bn` works cleanly on Flutter 3.50+.
  - Configured `formatter: page_width: 170` in `analysis_options.yaml` and `format: true` in `build.yaml`.

## What Was Cut
- No separate notice detail screen (cards expand in place per brief).
- No real backend, authentication, push notifications, or search bar.
- No widget, integration, or golden tests (21 unit tests only per brief).

## What I Would Do With More Time
- Connect to a real REST API with cursor-based pagination and ETag/conditional caching.
- Queue offline read/unread mutations locally and replay them automatically when connectivity returns.
- Persist the user's selected `ThemeMode` across app restarts in `SharedPreferences`.
- Use full ISO-8601 timestamps from the server so multi-day relative labels (`Yesterday`, `Mon`, `Sun`) are exact across time zones.
- Add semantic accessibility announcements for optimistic state changes and rollback snackbars, plus widget and golden tests for both English and Bangla layouts.

## AI Usage Log
All prompts used during development are logged one by one in [AI_USAGE_LOG.md](AI_USAGE_LOG.md).
