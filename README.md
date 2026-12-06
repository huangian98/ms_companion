<div align="center">
  <img src="assets/icon/app_icon.png" alt="MS Companion App Icon" width="116" />

  <h1>MS Companion</h1>

  <p>
    A privacy-first, offline-capable Flutter app for iOS and Android designed to assist people living with Multiple Sclerosis (MS).
  </p>

  <p>
    <img src="https://img.shields.io/badge/Flutter-3.35%2B-02569B?style=flat-square&logo=flutter&logoColor=white" alt="Flutter 3.35+" />
    <img src="https://img.shields.io/badge/Platforms-iOS%20%7C%20Android-0F766E?style=flat-square" alt="Platforms: iOS | Android" />
    <img src="https://img.shields.io/badge/Privacy-100%25%20Local--Only-006B61?style=flat-square" alt="Privacy: 100% Local-Only" />
    <img src="https://img.shields.io/badge/Encryption-SQLCipher%20%2B%20AES--256--GCM-115E59?style=flat-square" alt="Encryption: SQLCipher + AES-256-GCM" />
    <a href="https://github.com/huangian98/ms_companion/releases">
      <img src="https://img.shields.io/badge/Release-v1.0.1-0D9488?style=flat-square" alt="Release: v1.0.1" />
    </a>
    <a href="LICENSE">
      <img src="https://img.shields.io/badge/License-MIT-0F766E?style=flat-square" alt="License: MIT" />
    </a>
  </p>

  <p>
    <a href="#screenshots">Screenshots</a> ·
    <a href="#at-a-glance">At a Glance</a> ·
    <a href="#features">Features</a> ·
    <a href="#privacy--security">Privacy &amp; Security</a> ·
    <a href="#tech-stack--architecture">Architecture</a> ·
    <a href="#getting-started">Getting Started</a> ·
    <a href="#research--bibliography">Research</a>
  </p>
</div>

---

## Screenshots

<table align="center">
  <tr>
    <td align="center" width="260">
      <strong>Today Dashboard</strong><br/>
      <sub>Heat risk, sleep check-in &amp; spoon pacing</sub><br/><br/>
      <img src="docs/screenshots/today.png" alt="Today Dashboard" width="230" />
    </td>
    <td align="center" width="260">
      <strong>Interactive Companion</strong><br/>
      <sub>Sticky pet stage, evidence quotes &amp; missions</sub><br/><br/>
      <img src="docs/screenshots/companion.png" alt="Interactive Companion" width="230" />
    </td>
    <td align="center" width="260">
      <strong>Exercise &amp; Mindful Relief</strong><br/>
      <sub>Zero-spoon MBCT &amp; MS-friendly routines</sub><br/><br/>
      <img src="docs/screenshots/exercise_mbct.png" alt="Exercise and Mindful Pain Relief" width="230" />
    </td>
  </tr>
</table>
<table align="center">
  <tr>
    <td align="center" width="260">
      <strong>Mood &amp; Anxiety Check</strong><br/>
      <sub>PHQ-2 / GAD-2 private self-screening</sub><br/><br/>
      <img src="docs/screenshots/mood_check.png" alt="Mood and Anxiety Check" width="230" />
    </td>
    <td align="center" width="260">
      <strong>Low-Spoon / Flare Mode</strong><br/>
      <sub>High-contrast dark mode &amp; large tap targets</sub><br/><br/>
      <img src="docs/screenshots/low_spoon.png" alt="Low-Spoon Flare Mode" width="230" />
    </td>
  </tr>
</table>

---

## At a Glance

| | |
| :--- | :--- |
| **Offline-First &amp; Encrypted** | Encrypted **SQLCipher** database and per-file **AES-256-GCM** Health Vault on-device — zero accounts, telemetry, or cloud sync. |
| **Smart Energy &amp; Heat Pacing** | Daily Spoon budget, hydration counter, circadian **Time-of-Day Fatigue Pattern**, and live **Uhthoff's Heat Warnings** via Open-Meteo. |
| **Mindful Relief &amp; Mood Screening** | Audio-free **MBCT Pain &amp; Stress Relief** sessions with a synchronized **4-2-6 breathing pacer**, plus private **PHQ-2 / GAD-2** mood check-ins. |
| **Evidence-Based Companion** | Customizable virtual pet (`Mochi`) on a sticky interactive stage with 110+ cited MS encouragements, Cozy Sleep rest windows, Daily Missions, and Side Quests. |
| **Clinical Visit Prep** | 30s **Symbol-Digit Cognitive Check** (SDMT-inspired), **PDQ-5**, **MFIS-5**, and 1-tap **Neurologist Visit Prep PDF** &amp; CSV exports. |
| **Flare &amp; Foldable Ready** | One-tap **Low-Spoon / Flare Mode** high-contrast dark theme plus hinge-aware dual-pane layouts and responsive `NavigationRail` for foldables &amp; tablets. |

---

## Features

### Daily Pacing, Symptoms & Sleep

- **Morning Check-In &amp; Sleep Diary:** Log bedtime/wake-time, sleep onset latency, nighttime awakenings, derived sleep duration and sleep efficiency, 1–5 sleep quality and restorativeness, energy/readiness scales, MS sleep disruptors, and prioritized to-dos synced with Daily Missions.
- **1-Tap Symptom &amp; Wellbeing Check-In:** Record fatigue, brain fog, spasticity/pain, mobility, mood (1–5), trigger tags, **COM-B Fatigue Helpers &amp; Barriers**, and personal notes.
- **Time-of-Day Fatigue Pattern:** Summarizes morning, afternoon, and evening check-ins to surface recurring afternoon fatigue dips and energy trends.
- **Interactive Multi-Metric Trend Chart &amp; Flare Timeline:** Inspect `7D`, `14D`, `30D`, and `90D` windows across Fatigue, Brain Fog, Pain, Mobility, Mood, and Cognitive Score alongside a resolvable Flare / Relapse log.
- **Stamina Task Planner &amp; Hydration Pacing:** Allocate daily Spoon credits with Physical/Cognitive load tags, **Must / Should / Could** priorities, deferrable-task nudges on low-readiness or over-budget days, Expected vs. Actual effort calibration, `+250 mL` hydration tracking, and 1-tap fatigue support message templates.
- **MFIS-5 Clinical Fatigue Scale:** 5-item Modified Fatigue Impact Scale tracking physical, cognitive, and psychosocial fatigue burden.

### Companion, Mood & Mindful Relief

- **Interactive Pet Stage &amp; Care:** Sticky pet header while browsing the Companion tab for your customizable virtual pet (`Mochi` — Fox, Otter, Owl, Cat, Bunny, or Bear) with XP, Treats, Happiness, and Calm/Energy earned from daily self-care. Patting offers a 35% chance to cycle through 110+ research-grounded MS encouragements with their evidence topic and citation.
- **Cozy Sleep, Daily Missions &amp; Side Quests:**
  - **Cozy Sleep:** Grant gentle rest pacing (`+15 XP`, up to 2x/day) with a protective 15-minute cooldown before repeating Cozy Sleep or feeding treats.
  - **Daily Treat Missions &amp; Side Quests:** Complete 3 evidence-informed micro-missions each day across *Hydration &amp; Relief*, *Kindness &amp; Connection*, *Playful Joy*, and *Mindful Calm* (up to 5 weekly rerolls), alongside guilt-free **Side Quests** capped at `30 XP` and `3 treats` daily plus Flare Shields for low-energy days.
- **Mood &amp; Anxiety Check (PHQ-2 / GAD-2 / PHQ-4):** Private 4-item depression and anxiety self-screener with severity guidance, longitudinal history, and optional inclusion in your Neurologist Visit Prep PDF.
- **MS Exercise &amp; Mindful Pain Relief (MBCT):**
  - **Zero-Spoon MBCT Sessions:** Audio-free *MBCT Body Scan for Pain &amp; Spasticity*, *Mindful Stress &amp; Flare Grounding*, and *Mindful Bedtime Muscle Release* with an animated **4-2-6 breathing pacer**.
  - **Guided Mobility Routines:** Curated routines (*Cooling Breathwork &amp; Neck Release*, *Seated Spasticity &amp; Mobility Stretch*, *Chair Strength &amp; Posture*, *Gentle Balance &amp; Core Stability*) with seated modifications, adaptive heat/Low-Spoon recommendations, and custom workout logging.

### Medications, Heat Safety & Cognitive Checks

- **Medicine Tracker:** Supports daily oral pills, **multiple times daily** schedules, cyclic injections, infusions, and PRN medications, plus 8-zone **Injection-Site Rotation**, **Supply &amp; Refill Alerts**, and local dose reminders.
- **Heat Warning (Uhthoff's Phenomenon):** Fetches live temperature, humidity, apparent temperature, and local-timezone (`timezone=auto`) daily peak forecasts from the keyless **Open-Meteo** API via device GPS or comma-qualified city search (e.g., `Melbourne, Australia`), evaluating customizable °C/°F thresholds with MS cooling tips.
- **Cognitive Function &amp; Brain Fog:** **30-Second Symbol-Digit Check (SDMT-inspired)** with shuffled symbol-to-digit keys per test, **PDQ-5 Brain Fog Screener**, personal rested baselines, and normalized `0–100` Cognitive Scores.

### Health Vault, Reports & Adaptive Design

- **Health Vault, Emergency ID &amp; Appointments:** Store your MS profile (`RRMS`/`SPMS`/`PPMS`/`CIS`, allergies, blood type), care team contacts (one-tap call), MRI/lab PDFs or images, upcoming appointments, and a quick-access **Emergency Medical ID** card.
- **Neurologist Visit Prep &amp; CSV Export:** Generate a multi-section **PDF Visit Prep Summary** (profile, active medications &amp; adherence %, symptom averages, flare timeline, exercise, Cognitive Checks, **MFIS-5**, **PHQ-2/GAD-2**, and **COM-B Helpers &amp; Barriers**) or export symptom check-ins to **CSV**.
- **Low-Spoon / Flare Mode:** Instant high-contrast dark theme with larger typography and oversized tap targets tailored for fatigue or vision flares.
- **Foldable &amp; Tablet Adaptive Layout:** Responsive `NavigationRail` (`>= 600dp`), hinge-aware `FoldableTwoPane` dual-pane views with book/tabletop posture support, centered `AdaptiveContentContainer` reading widths, and constrained sheets.
- **Assistance &amp; Resources Directory:** Offline-first directory of global and regional MS organizations, helplines, financial aid, and cooling programs (`assets/resources/ms_directory.json`) plus personal saved links.

---

## Privacy & Security

> [!IMPORTANT]
> **100% Local-Only Storage:** MS Companion has no remote backend, analytics SDK, or user accounts. All personal health data remains encrypted strictly on your device.

| Layer | Implementation |
| :--- | :--- |
| **Encrypted Database** | On-device **SQLCipher** SQLite (`ms_companion_encrypted.sqlite`) enforced with `cipher_memory_security`, `secure_delete`, and in-memory `temp_store`. |
| **Health Vault Files** | Imported PDFs and images encrypted individually with **AES-256-GCM** using **HKDF-SHA256** per-file keys under opaque `.msv` filenames (zero-overwritten on deletion). |
| **Key Management** | Separate 256-bit database and Vault master keys stored in device-only non-synchronizable secure storage (`unlocked_this_device` iOS Keychain / Android Keystore with `allowBackup="false"`). |
| **App Lock &amp; Rotation** | Optional **210,000-iteration PBKDF2-HMAC-SHA256 PIN + Biometric App Lock** (`local_auth`) with persistent brute-force lockout and live database key rotation (`PRAGMA rekey`). |
| **Privacy Shield** | App-switcher protection overlay hides health content immediately when moving into the background. |

See [PRIVACY_POLICY.md](PRIVACY_POLICY.md) for complete details on local storage, device permissions, and Open-Meteo weather queries.

---

## Tech Stack & Architecture

| Layer | Technology |
| :--- | :--- |
| Framework | Flutter (`ios`, `android`) |
| State Management | `flutter_riverpod` |
| Routing | `go_router` |
| Encrypted Database | `drift` + `sqlcipher_flutter_libs` |
| Security | `flutter_secure_storage`, `local_auth`, `pointycastle`, `crypto` |
| Notifications | `flutter_local_notifications` + `timezone` |
| Weather &amp; Location | Open-Meteo (`http`) + `geolocator` |
| Charts &amp; Exports | `fl_chart`, `pdf`, `csv`, `share_plus`, `file_picker` |

<details>
<summary><strong>Explore project directory structure</strong></summary>

```text
lib/
├── main.dart
├── app.dart
├── core/
│   ├── database/       # Drift tables, migrations (schema v14), and DAOs
│   ├── layout/         # Foldable & large-screen hinge-aware adaptive layouts
│   ├── notifications/  # Medication & refill local notifications
│   ├── router/         # GoRouter bottom tabs & secondary routes
│   ├── security/       # Key management, AES-256-GCM Vault crypto, PBKDF2 PIN & LockScreen
│   └── theme/          # Standard light theme & Low-Spoon high-contrast theme
└── features/
    ├── companion/      # Virtual pet, interactive stage, daily missions, side quests & dialogue bank
    ├── dashboard/      # Today view, heat banner, pacing card, Low-Spoon toggle
    ├── exercise/       # Guided MS routines, MBCT sessions, breath pacer & workout history
    ├── heat/           # Open-Meteo client, city search, threshold evaluator & cooling tips
    ├── medications/    # Med CRUD, multiple-daily logic, site rotation & supply alerts
    ├── pacing/         # Daily Spoon, task priority, support templates & hydration tracker
    ├── reports/        # Neurologist Visit Prep PDF/CSV & app security settings
    ├── resources/      # Bundled regional MS directory & saved links
    ├── symptoms/       # Morning sleep diary, check-ins, circadian fatigue, MFIS-5, PHQ-2/GAD-2 & SDMT
    └── vault/          # MS profile, care team, encrypted MRI/lab files, Emergency ID & appointments
```

</details>

---

## Getting Started

### Prerequisites

- **Flutter SDK** (`3.35.x` / Dart `^3.9.0`)
- **Xcode** (for iOS builds and Simulator) and/or **Android SDK** (`minSdk 23`, Java 11)

### Setup & Run

```sh
# 1. Install dependencies
flutter pub get

# 2. (Optional) Regenerate Drift database code after editing tables
dart run build_runner build --delete-conflicting-outputs

# 3. Run static analysis and unit/widget tests
flutter analyze
flutter test

# 4. Run on a connected device or simulator
flutter run
```

---

## Research & Bibliography

See [BIBLIOGRAPHY.md](BIBLIOGRAPHY.md) for the academic and clinical evidence behind each module — covering **SDMT/BICAMS**, **PDQ-5/MSQLI**, **Uhthoff's heat sensitivity**, **MS exercise &amp; MBCT pain/stress relief**, **DMT adherence**, **COM-B fatigue self-management &amp; MFIS-5**, **circadian fatigue patterns**, **PHQ-2/GAD-2 mood screening**, **Morning Sleep Diary (CSD-M/SQS)**, and companion behavioral psychology citations.

---

## Medical Disclaimer

> [!NOTE]
> MS Companion is a personal organization, wellness tracking, and appointment-preparation tool. It does **not** provide medical advice, diagnosis, or treatment. Always consult your neurologist or qualified healthcare provider regarding symptoms, relapses, medications, mental health concerns, or exercise changes.

---

## License

This project is licensed under the MIT License — see [LICENSE](LICENSE) for full terms.

<p align="center">
  <a href="PRIVACY_POLICY.md">Privacy Policy</a> ·
  <a href="BIBLIOGRAPHY.md">Research Bibliography</a> ·
  <a href="https://github.com/huangian98/ms_companion/releases">Releases</a> ·
  <a href="LICENSE">MIT License</a>
</p>
