<p align="center">
  <img src="assets/icon/app_icon.png" alt="MS Companion App Icon" width="120" />
</p>

<h1 align="center">MS Companion</h1>

<p align="center">
  A privacy-first, offline-capable Flutter app for iOS and Android designed to assist people living with Multiple Sclerosis (MS).
</p>

---

## Features

- **Medicine Tracker**
  - Supports daily oral pills, **multiple times daily** schedules, cyclic injections, infusions, and PRN (as-needed) medications.
  - **Injection-Site Rotation:** Tracks recent injection zones across 8 body sites and suggests the least recently used site.
  - **Supply & Refill Alerts:** Optional remaining-dose tracking that automatically decrements on each dose and notifies you when supply drops to your threshold.
  - Edit medications, reschedule local reminders, and log or delete individual dose history entries.

- **Symptoms, Flares & Daily Pacing**
  - **1-Tap Daily Check-In:** Log fatigue, brain fog, spasticity/pain, mobility, mood (1–5), trigger tags, and notes.
  - **Flare / Relapse Timeline:** Log active flares, resolve them when symptoms settle, or delete entries.
  - **14-Day Trend Charts:** Visualize fatigue and brain fog trends over time.
  - **Spoon & Hydration Pacing:** Track daily energy ("Spoon") budget and water intake (`+250 mL`).

- **Cognitive Function & Brain Fog**
  - **30-Second Symbol-Digit Check (SDMT-Inspired):** Measures processing speed and reaction time using high-contrast geometric symbols, with symbol-to-digit mappings automatically shuffled to different positions between tests to avoid muscle memory.
  - **PDQ-5 Brain Fog Screener:** Optional 5-item Perceived Deficits Questionnaire (MSQLI) covering attention, memory, planning, and mental slowing.
  - **Personal Baseline & Comparable Cognitive Score (0–100):** Mark rested checks as your personal baseline, track your normalized 0–100 **Cognitive Score** over time on a trend chart, surface mild/noticeable brain fog signals, and include results in the Neurologist Visit Prep PDF.

- **Heat Warning (Uhthoff's Phenomenon)**
  - Fetches live temperature, humidity, apparent temperature, and daily peak forecasts from the keyless **Open-Meteo** API (using device GPS or a configurable fallback city).
  - Evaluates customizable °C/°F thresholds, triggers local warnings, and surfaces practical MS cooling tips.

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
  - Generate a **PDF Visit Prep Summary** covering MS profile, active meds, medication adherence %, symptom averages, flare history, and logged exercise activity.
  - Export symptom check-ins as **CSV**.

- **Low-Spoon / Flare Mode**
  - One-tap toggle to switch to a high-contrast dark theme with larger typography, simplified home layout, and oversized tap targets for fatigue or vision flares.

- **Assistance & Resources Directory**
  - Accessible from **Reports & Security**, featuring a bundled offline-first directory of global and regional MS organizations, helplines, financial aid, and cooling programs (`assets/resources/ms_directory.json`), plus user-saved personal resources.

---

## Privacy & Security

- **100% Local-Only Storage:** All health records are stored on-device in an encrypted **SQLite (SQLCipher)** database via Drift (`ms_companion_encrypted.sqlite`). There is no remote backend or user account tracking.
- **Key Management & App Lock:** The 32-byte encryption key is stored in `flutter_secure_storage` (iOS Keychain / Android Keystore, with an app-private fallback for unsigned simulator builds). Optional **PIN + Biometric App Lock** (`local_auth`) protects access on launch.
- **Privacy Policy:** See [PRIVACY_POLICY.md](PRIVACY_POLICY.md) for full details on local data storage, permissions, and Open-Meteo weather requests.

---

## Tech Stack & Project Structure

| Layer | Technology |
| :--- | :--- |
| Framework | Flutter (`ios`, `android`) |
| State Management | `flutter_riverpod` |
| Routing | `go_router` |
| Encrypted Database | `drift` + `sqlcipher_flutter_libs` |
| Security | `flutter_secure_storage` + `local_auth` |
| Notifications | `flutter_local_notifications` + `timezone` |
| Weather & Location | Open-Meteo (`http`) + `geolocator` |
| Charts & Exports | `fl_chart`, `pdf`, `csv`, `share_plus`, `file_picker` |

```text
lib/
├── main.dart
├── app.dart
├── core/
│   ├── database/       # Drift tables, migrations (schema v3), and DAOs
│   ├── notifications/  # Medication & refill local notifications
│   ├── router/         # GoRouter bottom tabs & secondary routes
│   ├── security/       # Key management, PIN hashing, biometric LockScreen
│   └── theme/          # Standard light theme & Low-Spoon high-contrast theme
└── features/
    ├── dashboard/      # Today view, heat banner, pacing card, Low-Spoon toggle
    ├── exercise/       # Guided MS routines, step timer & workout history
    ├── heat/           # Open-Meteo client, threshold evaluator & cooling tips
    ├── medications/    # Med CRUD, multiple-daily logic, site rotation & supply alerts
    ├── pacing/         # Daily Spoon & hydration tracker
    ├── reports/        # Neurologist Visit Prep PDF/CSV & app security settings
    ├── resources/      # Bundled regional MS directory & saved links
    ├── symptoms/       # 1-tap check-ins, flare logs & fl_chart trends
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

See [BIBLIOGRAPHY.md](BIBLIOGRAPHY.md) for the academic and clinical research behind each feature (SDMT/BICAMS, PDQ-5/MSQLI, Uhthoff's heat sensitivity, MS exercise guidelines, DMT adherence, and energy conservation).

---

## Medical Disclaimer

MS Companion is a personal organization, wellness tracking, and appointment-preparation tool. It does **not** provide medical advice, diagnosis, or treatment. Always consult your neurologist or qualified healthcare provider regarding symptoms, relapses, medications, or exercise changes.

---

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
