# Changelog

All notable changes to **MS Companion** starting from `2026-12-06` are documented in this file.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and the project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed
- **Repository-Relative Docs:** Replaced local filesystem path references in `AGENTS.md` with repository-relative instructions.

### Security
- Remove app-owned Vault import copies and abandoned health exports. Clean up Android shares after a short receiving-app handoff.
- Send generic medication and refill notifications and remove detailed notifications left by earlier versions.

### Fixed
- Made dose logging, daily pacing adjustments, and mission rewards atomic. Merged duplicate pacing rows on upgrade and refreshed daily views at local midnight and on resume.
- Made SQLCipher key rotation recoverable after an interruption and corrected pacing dates across daylight-saving changes.

### Performance
- Processed Vault imports and share copies in bounded buffers off the UI thread, with a 25 MiB limit for new imports and continued support for existing files.
- Repainted pet animations directly from their controllers, bypassing a widget rebuild on each animation tick.

## [1.0.1] - 2026-12-06

### Added
- **Autonomous Pet Idle Animations:** Added `PetIdleAction` and `PetIdlePose` in `lib/features/companion/pet_cartoon_painter.dart` plus `_idleActionController` and `_idleSchedulerTimer` in `lib/features/companion/interactive_pet_stage.dart` for all 6 species (`lookAround`, `earTwitch`, `headTilt`, `happyHop`, `pawWave`, `cozyYawn`), keeping animations calm in Flare/Low-Spoon/napping states.
- **Shared DateFormat Cache:** Added `AppDateFormats` in `lib/core/format/app_date_formats.dart` to reuse `DateFormat` instances across lists, charts, and PDF exports.
- **Documentation & Agent Guide:** Added `AGENTS.md` (with privacy-first, offline-capable, evidence-guided principles, DRY rules, and mandatory changelog workflow) and started `CHANGELOG.md`.
- **Tests:** Added regression tests for `AppDatabase.fetchVisitPrepSnapshot()`, SQLite index creation, `PetCartoonPainter.shouldRepaint`, `PetIdlePose` curves & mode filtering, and autonomous idle widget loops (`test/database_and_reports_test.dart`, `test/companion_stage_widget_test.dart`).

### Changed
- **Background-Isolate Crypto:** Offloaded async PIN hashing/verification (`SecurityService.setPin` / `verifyPin`) and Vault file encryption/decryption (`VaultCryptoService.writeEncryptedFile` / `readDecryptedFile` / `migratePlaintextFile`) to `Isolate.run(...)` with derived key buffers zero-filled in `finally`, and cut inner-loop allocations in `_pbkdf2HmacSha256`.
- **Companion Rendering & Animation Efficiency:** Wrapped the companion canvas in a dedicated `RepaintBoundary`, cached the merged `Listenable`, removed per-frame `setState` from `_tickParticles()`, cached stroke `_ink(...)` `Paint`s, and replaced unconditional `shouldRepaint => true` with field-level checks.
- **Scoped Rebuild Isolation:** Converted `DashboardScreen` to a `StatelessWidget` with domain-scoped `ConsumerWidget` cards and moved achievement stream watches in `CompanionScreen` into an isolated `_AchievementsSection` using `.select(...)`.
- **Database Indexes & Parallel Visit Prep:** Added idempotent `CREATE INDEX IF NOT EXISTS` statements in `AppDatabase.beforeOpen`, extracted shared `_dayBounds`, and added `getRecentCheckIns()` plus `VisitPrepSnapshot` / `fetchVisitPrepSnapshot()` for parallel PDF report queries.

### Removed
- **Dead Code Cleanup:** Removed unused `SymptomsScreen`, `_InteractiveTrendCardAlias`, and an unused `go_router` import from `lib/features/symptoms/symptoms_screen.dart`.
