# AGENTS.md — MS Companion

Instructions and architectural invariants for coding agents working in this repository (`ms_companion`).

> **Mandatory:** Read [CHANGELOG.md](CHANGELOG.md) before starting any task to stay aligned with recent changes, and record notable additions, refactors, fixes, or security updates under `## [Unreleased]` in [CHANGELOG.md](CHANGELOG.md) as part of your work.

## 1. Overarching Principles

Every change must preserve three core product principles:

- **Privacy-First:** Keep all health records, screenings, and Vault files encrypted strictly on-device (`SQLCipher` + `AES-256-GCM` with device-only, non-syncable keys). Never introduce remote backends, accounts, analytics/telemetry SDKs, cloud backups, or plaintext persistence of health data.
- **Offline-Capable:** Every core workflow (daily check-ins, pacing, medications, companion, cognitive/MFIS-5/PHQ-2/GAD-2 checks, MBCT & exercise routines, Health Vault, PDF/CSV exports, and the bundled MS resources directory) must work fully offline. Optional network calls (currently only keyless Open-Meteo weather/geocoding) must degrade gracefully without blocking the UI.
- **Evidence-Guided:** Ground wellness tools, prompts, pacing strategies, and companion dialogue in peer-reviewed MS clinical and behavioral research (e.g., SDMT/BICAMS, PDQ-5/MSQLI, MFIS-5, PHQ-2/GAD-2, CSD-M/SQS sleep diary, COM-B fatigue self-management, Uhthoff's heat safety, and MBCT/ACT). Document new sources in [BIBLIOGRAPHY.md](BIBLIOGRAPHY.md), frame outputs as personal self-tracking rather than medical diagnosis/advice, and design every interaction to remain non-punitive and low-friction during fatigue or flares.

## 2. Project Overview

- **App:** **MS Companion** — a privacy-first, offline-capable Flutter application (`ios`, `android`, Dart SDK `^3.9.0`, package `ms_companion`) for people living with Multiple Sclerosis (MS).
- **Network & Telemetry:** Strictly local-only with zero backend, analytics SDKs, or user accounts. The only optional outbound network call is the keyless **Open-Meteo** API in `lib/features/heat/heat_service.dart`.
- **State & Navigation:** `flutter_riverpod` (`NotifierProvider`, `StreamProvider`, `FutureProvider`) and `go_router` (`appRouter` in `lib/core/router/app_router.dart`).

## 3. Essential Commands

Run commands from the repository root:

```sh
# Install / update dependencies
flutter pub get

# Regenerate Drift database code after modifying lib/core/database/tables.dart or app_database.dart
dart run build_runner build --delete-conflicting-outputs

# Static analysis and full test suite (must pass cleanly with zero warnings)
flutter analyze
flutter test

# Platform builds
flutter build ios --simulator --no-codesign
flutter build apk --release
```

## 4. Architecture & Directory Map

```text
lib/
├── main.dart                       # Opens encrypted SQLCipher DB, initializes notifications, runs _AppBootstrap privacy shield
├── app.dart                        # MsCompanionApp: watches lowSpoonModeProvider & isUnlockedProvider; routes to LockScreen or appRouter
├── core/
│   ├── providers.dart              # Root providers (databaseProvider, securityServiceProvider, notificationServiceProvider, lowSpoonModeProvider, isUnlockedProvider)
│   ├── database/
│   │   ├── tables.dart             # Drift tables (19 tables, schema v15)
│   │   └── app_database.dart       # AppDatabase DAOs, migrations, beforeOpen indexes, VisitPrepSnapshot
│   ├── format/app_date_formats.dart# Cached DateFormat singletons for lists, charts, and PDF exports
│   ├── layout/foldable_layout.dart # NavigationRail/FoldableTwoPane hinge avoidance & AdaptiveContentContainer
│   ├── notifications/              # Local medication & heat alert scheduling
│   ├── router/app_router.dart      # ShellRoute bottom tabs (/today, /meds, /companion, /vault, /exercise) + /reports, /resources, /cognitive, /mfis, /morning, /mood
│   ├── security/
│   │   ├── security_service.dart   # Keychain/Keystore keys, 210k PBKDF2 PINs, lockout backoff, biometricOnly auth
│   │   ├── vault_crypto_service.dart# AES-256-GCM + HKDF-SHA256 ("MSV1") per-file Vault encryption & secure delete
│   │   └── lock_screen.dart        # Explicit PIN + optional user-tapped biometric unlock UI
│   └── theme/                      # AppTheme.light() & AppTheme.lowSpoonHighContrast(), ui_components.dart
└── features/
    ├── companion/                  # companion_screen.dart, interactive_pet_stage.dart, pet_cartoon_painter.dart, companion_logic.dart, daily_missions_logic.dart, pet_dialogue_bank.dart, pet_customize_sheet.dart
    ├── dashboard/                  # dashboard_screen.dart (Today view & scoped ConsumerWidget cards)
    ├── exercise/                   # exercise_screen.dart & exercise_catalog.dart (MS routines + zero-spoon MBCT + 4-2-6 breath pacer)
    ├── heat/                       # heat_banner.dart & heat_service.dart (Uhthoff alerts + Open-Meteo geocoding/forecast)
    ├── medications/                # medications_screen.dart & medication_logic.dart
    ├── pacing/                     # pacing_widget.dart & pacing_logic.dart (Spoon budget, hydration, support share templates)
    ├── reports/                    # report_service.dart & reports_and_settings_screen.dart (PDF Visit Prep, CSV, key rotation, App Lock)
    ├── resources/                  # resources_screen.dart & bundled assets/resources/ms_directory.json
    ├── symptoms/                   # symptoms_screen.dart (sheet helpers & InteractiveTrendCard), morning_checkin_*, mfis_*, mood_screener_*, circadian_fatigue_logic.dart, fatigue_factors_logic.dart, cognitive_test_*
    └── vault/                      # vault_screen.dart (encrypted MRI/lab files, care team, appointments, Emergency ID)
test/                               # Unit, database, security, heat, layout, and widget tests
```

## 5. Security & Privacy Invariants

1. **SQLCipher Enforcement (`lib/core/database/app_database.dart`):**
   - `AppDatabase.openEncrypted` must verify `PRAGMA cipher_version` is non-empty (refusing plaintext fallback), configure `PRAGMA cipher_compatibility = 4`, `PRAGMA cipher_memory_security = ON`, `PRAGMA secure_delete = ON`, `PRAGMA temp_store = MEMORY`, and `PRAGMA foreign_keys = ON`.
   - `SecurityService` validates keys as 64-character hex (`isValidHexKey`) and stages the pending key in device-only secure storage before rotating keys via `rekeyDatabase` (`PRAGMA rekey`). Keep both keys available until a read-only SQLCipher connection verifies the new key.
2. **Device-Only Key Storage (`lib/core/security/security_service.dart`):**
   - Keys are stored separately (`ms_companion_db_key_v1`, `ms_companion_vault_key_v1`) using non-synchronizable settings (`KeychainAccessibility.unlocked_this_device`, `synchronizable: false` on iOS; `allowBackup="false"` on Android).
   - App-private file fallback (`_fallbackFile`) in `_readSecret`/`_writeSecret`/`_deleteSecret` MUST remain gated behind `if (!kDebugMode) rethrow;` (strictly for unsigned debug iOS Simulator `-34018`).
3. **Off-UI-Thread Cryptography:**
   - Async `SecurityService.setPin` / `verifyPin` (`210,000`-iteration `PBKDF2-HMAC-SHA256`) and async `VaultCryptoService.writeEncryptedFile` / `readDecryptedFile` / `migratePlaintextFile` (`HKDF-SHA256` + `AES-256-GCM`) run in `Isolate.run(...)` with derived key bytes zero-filled in `finally`. Keep the underlying static `hashPinWithPbkdf2`, `verifyPinHash`, `encryptBytes`, and `decryptBytes` methods pure and synchronous for tests.
4. **App Lock & Anti-Passcode-Loop (`lib/core/security/lock_screen.dart`, `lib/main.dart`):**
   - NEVER auto-trigger `authenticateBiometric()` in `LockScreen.initState()`. Biometrics must only run on explicit user tap (`_tryBiometric`), and `local_auth` calls must keep `biometricOnly: true` so iOS never traps users in a repeating system passcode prompt.
   - Preserve the `_AppBootstrap` privacy overlay (`MS Companion Protected`) and `isUnlockedProvider.notifier.lock()` on `AppLifecycleState.paused` / `hidden`.
5. **Safe Exports (`lib/core/security/vault_crypto_service.dart`, `lib/features/reports/report_service.dart`):**
   - Scrub temporary shared files with `VaultCryptoService.secureDeleteFile` in `finally`.
   - Sanitize CSV text cells via `ReportService.sanitizeCsvCell` to block spreadsheet formula injection (`=`, `+`, `-`, `@`, `\t`, `\r`).

## 6. Coding, Performance & UI Conventions

- **DRY (Don't Repeat Yourself):** Never duplicate business logic, queries, or UI building blocks. Extract shared helpers, parameterized loops/tables, and reusable widgets — using `lib/core/theme/ui_components.dart`, `lib/core/layout/foldable_layout.dart`, `AppDateFormats`, `_dayBounds`/`VisitPrepSnapshot` in `app_database.dart`, and feature `*_logic.dart` files rather than copy-pasting code across screens or services.
- **Pure Logic Separation:** Keep clinical formulas, quotas, scoring, and pose math inside pure Dart classes (`companion_logic.dart`, `daily_missions_logic.dart`, `pacing_logic.dart`, `medication_logic.dart`, `cognitive_test_logic.dart`, `mood_screener_logic.dart`, `circadian_fatigue_logic.dart`, `PetIdlePose`) for fast unit testing without UI or DB dependencies.
- **Scoped Riverpod Subscriptions:** Never watch high-churn streams at screen root if only one sub-card consumes them. Follow the pattern in `DashboardScreen` (`StatelessWidget` + focused `ConsumerWidget` sections) and `CompanionScreen` (`.select(...)` for `flareLogsProvider` and isolated `_AchievementsSection`).
- **60 FPS Pet Animation & Canvas Discipline:**
  - In `interactive_pet_stage.dart`, merge `AnimationController`s once in `initState` (`_stageAnimation`), wrap the `CustomPaint` subtree in a `RepaintBoundary`, mutate particles in `_tickParticles()` without `setState`, and always cancel timers (`_idleSchedulerTimer`) and dispose all controllers in `dispose()`.
  - In `pet_cartoon_painter.dart`, reuse cached `_ink(...)` `Paint` instances and maintain accurate field checks in `shouldRepaint`. Keep idle animations calm in `flareMode`, `lowSpoon`, `lowSleepOrMorning`, and napping states (`isNapping` / `!canFeed`).
- **Accessibility, Foldables & Asset Hygiene:**
  - Support **Low-Spoon / Flare Mode** (`lowSpoonModeProvider`) across new cards and controls using `Theme.of(context).colorScheme`.
  - Respect foldable/tablet breakpoints with `FoldableTwoPane`, `AdaptiveContentContainer`, and `kFoldableSheetConstraints`, and test compact layouts at `390x844` with zero overflow.
  - Reuse `AppDateFormats` (`lib/core/format/app_date_formats.dart`) instead of constructing `DateFormat` inside `.map()` / `build()` loops.
  - Store README images/screenshots in `docs/screenshots/` (never under `assets/` so they are not bundled into app binaries).

## 7. UI Style Guide (Normal vs. Low-Spoon Mode)

Themes live in `lib/core/theme/app_theme.dart` and shared primitives live in `lib/core/theme/ui_components.dart`. Toggling `lowSpoonModeProvider` switches `MsCompanionApp` instantly (`themeAnimationDuration: Duration.zero`) between `ThemeMode.light` and `ThemeMode.dark`.

| Token / Area | Normal Style (`AppTheme.light()`) | Low-Spoon / Flare Style (`AppTheme.lowSpoonHighContrast()`) |
| :--- | :--- | :--- |
| **Visual Tone** | Calm, warm-sage sanctuary for daily pacing & tracking | High-contrast, low-glare dark mode for fatigue & vision flares |
| **Background & Surfaces** | Scaffold `#F3F7F6`; Cards/Nav/Dialogs `#FFFFFF`; Inputs `#F6FAF9`; Surface ladder `#FDFEFE` / `#F3F7F6` / `#EDF3F1` / `#E3ECE9` | Scaffold `#0B0F14`; Cards/Nav/Dialogs/Sheets `#161D26`; Container Highest `#232D3B` |
| **Accents & Semantic Colors** | Primary seed teal `#0D736B`; Secondary warm amber `#D97706`; Tertiary soft indigo `#5B6AD0` | Primary mint-teal `#5EEAD4` (`#134E4A` / `#CCFBF1`); Secondary amber `#FBBF24` (`#451A03` / `#FEF3C7`); Tertiary `#A5B4FC` (`#1E1B4B` / `#E0E7FF`); Error `#FCA5A5` (`#450A0A` / `#FEE2E2`); all with `Colors.black` on-accent |
| **Borders & Elevation** | `elevation: 0`; `20px` card radius with subtle `1px` `outlineVariant` (`0.45` alpha) | `elevation: 0`; `20px` card radius with high-visibility `1.5px` `#5EEAD4` border (`1.2px` on dialogs) |
| **Typography** | M3 scale with `w700` titles (`AppBar` `21px`), `bodyLarge` height `1.45`, `bodyMedium` height `1.4` | Enlarged text (`AppBar` `22px` bold, `headlineMedium` `28px`, `titleLarge` `22px`, `titleMedium` `19px`, `bodyLarge` `18px` `#FFFFFF`, `bodyMedium` `16px` `#E2E8F0`, `labelLarge` `18px` bold) |
| **Tap Targets & Controls** | Filled `48×48` (`14px` radius); Outlined `44×44` (`14px`); Chips `12px`; linear progress `8px` pill | Oversized Filled `64×60` (`16px` radius); Outlined `56×52` (`16px`, `1.4px` `#5EEAD4` border); Chips `14px`; linear progress `10px` pill |
| **Dialogs, Sheets & Alerts** | `24px` dialog & top sheet radius (`showDragHandle: true`), floating SnackBars (`14px`) | `24px` dialog & top sheet radius (`showDragHandle: true`), `#161D26` fill, floating SnackBars (`16px`) |

### Style Implementation Rules

- **Use Theme Tokens Only:** Never hardcode light-only fills or dark text (`Colors.white`, `Colors.black87`) in feature widgets; always read `Theme.of(context).colorScheme` and `Theme.of(context).textTheme` so both Normal and Low-Spoon modes maintain readable contrast.
- **Reuse Shared UI Primitives:** Build card headers, icons, and pills using `SectionHeading`, `IconBadge`, and `MetricPill` from `lib/core/theme/ui_components.dart`, keeping consistent `16px` card padding and `12–16px` vertical spacing between cards.
- **Calm Flare-Mode Motion:** Keep visuals steady and soothing when `lowSpoonModeProvider` or `flareMode` is active (e.g., `PetIdlePose` omits `happyHop` and avoids sudden flashes; theme toggles use `themeAnimationDuration: Duration.zero`).

## 8. Database & Migration Rules

- Current Drift schema version is **`15`** (`lib/core/database/app_database.dart`, `tables.dart`). Any schema change requires incrementing `schemaVersion`, adding an `onUpgrade` step, and regenerating `app_database.g.dart` via `build_runner`.
- `beforeOpen` maintains idempotent `CREATE INDEX IF NOT EXISTS` statements via `_indexStatements`; reuse `_dayBounds(DateTime)` for day-range queries.
- Use `VisitPrepSnapshot` (`fetchVisitPrepSnapshot()`) for one-shot multi-table PDF queries rather than `.watch(...).first`.
- In tests, construct `AppDatabase.inMemory()`, call `await db.ensureDefaults()`, and register `addTearDown(db.close)`.

## 9. Companion Mechanics & Documentation

- **Companion Quotas & Rules (`lib/features/companion/companion_logic.dart`):**
  - **Patting:** `35%` (`petMessageChangeChance = 0.35`) chance to cycle the research quote; `+5 XP` per pet up to `25 XP/day`.
  - **Sticky Stage (`_StickyPetStageCard`):** Keeps `showTreatBar: false` to stay compact on phones.
  - **Cozy Sleep:** `+15 XP`, max `2x/day`, enforces a `15`-minute cooldown blocking both repeat Cozy Sleep and treat feeding (`canSleep`, `canFeed`).
  - **Side Quests:** Capped at `30 XP` and `3 treats` per calendar day.
- Keep [CHANGELOG.md](CHANGELOG.md), [BIBLIOGRAPHY.md](BIBLIOGRAPHY.md), and [PRIVACY_POLICY.md](PRIVACY_POLICY.md) updated whenever changes ship or evidence-based content, permissions, or storage behavior change.
