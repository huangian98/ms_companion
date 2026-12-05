<p align="center">
  <img src="assets/icon/app_icon.png" alt="MS Companion App Icon" width="120" />
</p>

<h1 align="center">MS Companion</h1>

<p align="center">
  A privacy-first, offline-capable Flutter app for iOS and Android designed to assist people living with Multiple Sclerosis (MS).
</p>

---

## Screenshots

<table align="center">
  <tr>
    <td align="center">
      <strong>Today Dashboard</strong><br/>
      <img src="docs/screenshots/today.png" alt="Today Dashboard" width="230" />
    </td>
    <td align="center">
      <strong>Interactive Companion</strong><br/>
      <img src="docs/screenshots/companion.png" alt="Interactive Companion" width="230" />
    </td>
    <td align="center">
      <strong>Exercise &amp; Mindful Relief</strong><br/>
      <img src="docs/screenshots/exercise_mbct.png" alt="Exercise and Mindful Pain Relief" width="230" />
    </td>
  </tr>
</table>
<table align="center">
  <tr>
    <td align="center">
      <strong>Mood &amp; Anxiety Check</strong><br/>
      <img src="docs/screenshots/mood_check.png" alt="Mood and Anxiety Check" width="230" />
    </td>
    <td align="center">
      <strong>Low-Spoon / Flare Mode</strong><br/>
      <img src="docs/screenshots/low_spoon.png" alt="Low-Spoon Flare Mode" width="230" />
    </td>
  </tr>
</table>

---

## Features

- **Medicine Tracker**
  - Supports daily oral pills, **multiple times daily** schedules, cyclic injections, infusions, and PRN (as-needed) medications.
  - **Injection-Site Rotation:** Tracks recent injection zones across 8 body sites and suggests the least recently used site.
  - **Supply & Refill Alerts:** Optional remaining-dose tracking that automatically decrements on each dose and notifies you when supply drops to your threshold.
  - Edit medications, reschedule local reminders, and log or delete individual dose history entries.

- **Today (Symptoms, Flares & Stamina Pacing)**
  - **Morning Check-In & Sleep Diary:** Capture bedtime/wake-time, sleep onset latency, nighttime awakenings, derived sleep duration and sleep efficiency, 1–5 sleep quality & restorativeness, energy/readiness scales, MS sleep disruptors, and optional daily to-dos synced with Daily Missions.
  - **1-Tap Daily Check-In:** Log fatigue, brain fog, spasticity/pain, mobility, mood (1–5), trigger tags, **COM-B Fatigue Helpers & Barriers**, and notes.
  - **Flare / Relapse Timeline:** Log active flares, resolve them when symptoms settle, or delete entries.
  - **Interactive Multi-Metric Trend Chart:** Switch between `7D`, `14D`, `30D`, and `90D` windows and toggle Fatigue, Brain Fog, Pain, Mobility, Mood, and Cognitive Score.
  - **Stamina Task Planner & Hydration Pacing:** Plan daily activities with Spoon credits, Physical/Cognitive load tags, **Must / Should / Could** priority levels, deferrable-task nudges during low-readiness or over-budget days, Expected vs. Actual effort calibration, hydration tracking (`+250 mL` / undo), and 1-tap invisible-fatigue support communication templates.
  - **MFIS-5 Clinical Fatigue Scale:** 5-item Modified Fatigue Impact Scale tracking physical, cognitive, and psychosocial fatigue impact.

- **Companion (Virtual Pet, Daily Missions & Flare Care)**
  - **Interactive Cartoon Pet Stage:** Sticky header while browsing the Companion tab for a customizable virtual pet (`Mochi` — Fox, Otter, Owl, Cat, Bunny, or Bear) with XP, Treats, Happiness, and Calm/Energy earned from everyday self-care, Cozy Sleep pacing (`+15 XP`, up to 2x/day with a 15-minute repeat and feeding rest window), and 110+ research-grounded MS self-management and psychological encouragement lines showing their evidence topic and citation.
  - **Daily Missions & Treats:** Complete 3 evidence-informed everyday micro-missions each day across *Hydration & Relief*, *Kindness & Connection*, *Playful Joy*, and *Mindful Calm* (plus optional Morning Check-In to-dos) to earn Treats and XP, with up to 5 weekly mission rerolls.
  - **Gamified Flare Care System:** Flare Shields protect your progress during active flares, with zero-guilt self-care quests and 8 MS-friendly achievements.

- **Cognitive Function & Brain Fog**
  - **30-Second Symbol-Digit Check (SDMT-Inspired):** Measures processing speed and reaction time using high-contrast geometric symbols, with symbol-to-digit mappings automatically shuffled to different positions between tests to avoid muscle memory.
  - **PDQ-5 Brain Fog Screener:** Optional 5-item Perceived Deficits Questionnaire (MSQLI) covering attention, memory, planning, and mental slowing.
  - **Personal Baseline & Comparable Cognitive Score (0–100):** Mark rested checks as your personal baseline, track your normalized 0–100 **Cognitive Score** over time on a trend chart, surface mild/noticeable brain fog signals, and include results in the Neurologist Visit Prep PDF.

- **Heat Warning (Uhthoff's Phenomenon)**
  - Fetches live temperature, humidity, apparent temperature, and local-timezone (`timezone=auto`) daily peak forecasts from the keyless **Open-Meteo** API using device GPS or a searchable fallback city.
  - Supports comma-qualified city search and disambiguation (e.g., `Melbourne, Australia`), displays the active weather location alongside a 1-tap refresh action, evaluates customizable °C/°F thresholds, triggers local warnings, and surfaces practical MS cooling tips.

- **MS Exercise & Mobility**
  - Curated MS-friendly routines (*Cooling Breathwork & Neck Release*, *Seated Spasticity & Mobility Stretch*, *Chair Strength & Posture*, *Gentle Balance & Core Stability*).
  - **Guided Step Timer:** Includes seated modifications, rest breaks, pause/skip, and a guilt-free **Finish & Log** option.
  - **Adaptive Recommendations:** Prioritizes cooling- and seated-friendly routines during heat advisories or Low-Spoon Mode, with optional Spoon deduction synced to daily pacing.
  - Log custom workouts, track 7-day active minutes, and delete entries.

- **Health Vault, Emergency ID & Appointments**
  - Store your MS profile (RRMS/SPMS/PPMS/CIS, allergies, blood type), care team contacts (one-tap call), and local MRI/lab PDFs or images.
  - Quick-access **Emergency Medical ID** card from the home bar and Vault.
  - Appointment tracker for neurologist visits, MRI scans, lab work, and infusions.

- **Neurologist Visit Prep & Reports**
  - Generate a **PDF Visit Prep Summary** covering MS profile, active meds, medication adherence %, symptom averages, flare history, exercise activity, Cognitive Checks, **MFIS-5 Fatigue Impact**, and **COM-B Fatigue Helpers & Barriers**.
  - Export symptom check-ins (including `Triggers`, `Helpers`, and `Barriers`) as **CSV**.

- **Low-Spoon / Flare Mode**
  - One-tap toggle to switch to a high-contrast dark theme with larger typography and oversized tap targets while keeping all Today tab tools accessible during fatigue or vision flares.

- **Foldable & Large-Screen Adaptive Layout**
  - Adapts across phone cover screens, unfolded foldables, and tablets with a responsive `NavigationRail` (`>= 600dp`), hinge-aware dual-pane layouts (`FoldableTwoPane`) with book-posture hinge avoidance and optional tabletop posture support, centered `AdaptiveContentContainer` reading widths, and constrained modal bottom sheets.

- **Assistance & Resources Directory**
  - Accessible from **Reports & Security**, featuring a bundled offline-first directory of global and regional MS organizations, helplines, financial aid, and cooling programs (`assets/resources/ms_directory.json`), plus user-saved personal resources.

---

## Privacy & Security

- **100% Local-Only Storage & Vault File Encryption:** All health records are stored on-device in an encrypted **SQLite (SQLCipher)** database (`ms_companion_encrypted.sqlite`, with `cipher_memory_security`, `secure_delete`, and in-memory `temp_store`), and imported Vault PDFs/images are individually encrypted with **AES-256-GCM** + HKDF-SHA256 per-file keys under opaque `.msv` filenames (zero-overwritten on deletion). There is no remote backend or user account tracking.
- **Device-Only Key Management, App Lock & Key Rotation:** Separate 256-bit database and Vault master keys are stored in `flutter_secure_storage` with non-synchronizable device-only settings (`unlocked_this_device` iOS Keychain / Android Keystore with `allowBackup="false"`). Optional **210,000-iteration PBKDF2-HMAC-SHA256 PIN + Biometric App Lock** (`local_auth`) includes persistent brute-force lockout, an app-switcher privacy shield, and in-app database key rotation (`PRAGMA rekey`).
- **Privacy Policy:** See [PRIVACY_POLICY.md](PRIVACY_POLICY.md) for full details on local data storage, permissions, and Open-Meteo weather requests.

---

## Tech Stack & Project Structure

| Layer | Technology |
| :--- | :--- |
| Framework | Flutter (`ios`, `android`) |
| State Management | `flutter_riverpod` |
| Routing | `go_router` |
| Encrypted Database | `drift` + `sqlcipher_flutter_libs` |
| Security | `flutter_secure_storage`, `local_auth`, `pointycastle`, `crypto` |
| Notifications | `flutter_local_notifications` + `timezone` |
| Weather & Location | Open-Meteo (`http`) + `geolocator` |
| Charts & Exports | `fl_chart`, `pdf`, `csv`, `share_plus`, `file_picker` |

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
    ├── companion/      # Virtual pet, interactive stage, daily missions & dialogue bank
    ├── dashboard/      # Today view, heat banner, pacing card, Low-Spoon toggle
    ├── exercise/       # Guided MS routines, step timer & workout history
    ├── heat/           # Open-Meteo client, city search, threshold evaluator & cooling tips
    ├── medications/    # Med CRUD, multiple-daily logic, site rotation & supply alerts
    ├── pacing/         # Daily Spoon, task priority, support templates & hydration tracker
    ├── reports/        # Neurologist Visit Prep PDF/CSV & app security settings
    ├── resources/      # Bundled regional MS directory & saved links
    ├── symptoms/       # Morning sleep diary, check-ins, MFIS-5, COM-B tags & cognitive checks
    └── vault/          # MS profile, care team, MRI/lab files, Emergency ID & appointments
```

---

## Getting Started

### Prerequisites

- Flutter SDK (`3.35.x` / Dart `^3.9.0`)
- Xcode (for iOS builds/Simulator) and/or Android SDK (`minSdk 23`, Java 11)

### Setup & Run

```sh
# 1. Install dependencies
flutter pub get

# 2. (Optional) Regenerate Drift database code after editing tables
dart run build_runner build --delete-conflicting-outputs

# 3. Run static analysis and tests
flutter analyze
flutter test

# 4. Run on a connected device or simulator
flutter run
```

---

## Research & Bibliography

See [BIBLIOGRAPHY.md](BIBLIOGRAPHY.md) for the academic and clinical research behind each feature (SDMT/BICAMS, PDQ-5/MSQLI, Uhthoff's heat sensitivity, MS exercise guidelines, DMT adherence, COM-B fatigue self-management & MFIS-5, Morning Sleep Diary CSD-M/SQS, and companion behavioral/psychological dialogue).

---

## Medical Disclaimer

MS Companion is a personal organization, wellness tracking, and appointment-preparation tool. It does **not** provide medical advice, diagnosis, or treatment. Always consult your neurologist or qualified healthcare provider regarding symptoms, relapses, medications, or exercise changes.

---

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
