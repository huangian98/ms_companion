# Privacy Policy — MS Companion

**Effective Date:** December 4, 2026

**MS Companion** is built on a **100% local-only, privacy-first** architecture. We do not collect, sell, rent, or transmit your personal or medical information to our servers.

---

## 1. Zero-Collection Architecture

- **No Accounts & No Cloud Backend:** MS Companion does not require registration, login, email addresses, or cloud sync.
- **No Analytics, Telemetry, or Ads:** The app contains no third-party analytics SDKs, crash-reporting trackers, behavioral profiling, or advertising networks.

---

## 2. Information Stored Locally on Your Device

All information you enter stays solely on your device inside an encrypted **SQLCipher (SQLite)** database (`ms_companion_encrypted.sqlite`) and your app's private sandbox:

- **Profile & Emergency Info:** Name, MS type, diagnosis date, blood type, allergies, emergency contact, preferred units (°C/°F), and region.
- **Care Team & Appointments:** Clinician/clinic contacts, scheduled neurologist visits, MRI scans, bloodwork, and infusions.
- **Medications & Logs:** Medication names, dosages, schedules, dose adherence history, injection-site rotation logs, and supply/refill thresholds.
- **Symptoms, Flares, Sleep & Pacing:** Daily check-in ratings, trigger tags, COM-B fatigue helpers and barriers, MFIS-5 fatigue scores, Morning Check-In & Sleep Diary logs (bedtime/wake-time, sleep quality, disruptors, energy/readiness, optional daily to-dos), flare/relapse logs, hydration intake, Stamina Pacing tasks, and daily Spoon counts.
- **Cognitive, Companion & Exercise Records:** Symbol-digit cognitive test scores, reaction times, PDQ-5 responses, baseline flags, virtual companion & Daily Missions progress, and exercise session logs.
- **Health Document Vault:** MRI reports, lab PDFs, and images you choose to import are encrypted with **AES-256-GCM** using HKDF-SHA256 derived per-file keys and stored under opaque `.msv` filenames in the app's private `vault_docs` directory.

### How Local Data Is Protected
- **Database & Key Encryption:** Your local database is encrypted using **SQLCipher** (with `cipher_memory_security`, `secure_delete`, and in-memory temporary storage active), and both your 256-bit database key and separate 256-bit Vault master key are stored under device-only hardware-backed Keychain / Android Keystore (`unlocked_this_device`, cloud sync disabled; `allowBackup="false"` on Android). *(In debug builds only — such as unsigned iOS Simulator developer builds without Keychain entitlements — the app falls back to an app-private support file.)* You can also rotate your database encryption key inside **Reports & Security**.
- **Optional App Lock & Privacy Shield:** You can enable a **PIN and/or Biometric Lock** (Face ID / Touch ID / Android Biometrics) in **Reports & Security**. PINs are stored only as 210,000-iteration salted **PBKDF2-HMAC-SHA256** hashes with persistent escalating brute-force lockout, an app-switcher privacy shield hides sensitive screens when backgrounded, and biometric authentication is handled exclusively by your device's operating system.

---

## 3. Network Activity & Third-Party Services

MS Companion operates offline except when you use the following optional features:

- **Open-Meteo Weather Service (`https://api.open-meteo.com`):** To provide heat-sensitivity (Uhthoff's phenomenon) warnings, the app sends **only** latitude and longitude coordinates (either from device GPS if enabled and permitted, or from your chosen fallback city) to Open-Meteo to retrieve current temperature, humidity, apparent temperature, and local-timezone forecast maxima. **No name, health records, device ID, or account data is ever sent.**
- **Open-Meteo Geocoding Service (`https://geocoding-api.open-meteo.com`):** When you search for or save a fallback city in Heat Settings, **only** the city query text is sent to Open-Meteo's keyless geocoding API to resolve coordinates; no personal or health data is ever sent.
- **External Links & Phone Calls:** Tapping a care team phone number or a link in the Assistance & Resources directory opens your device's native phone dialer or web browser. Those external sites and services are governed by their own privacy policies.

---

## 4. Device Permissions

All system permissions are optional and requested only for specific features:

- **Location (When In Use):** Used solely to look up local weather conditions for heat warnings. If denied or disabled, the app uses your configured fallback city coordinates instead.
- **Notifications:** Used solely to deliver local on-device medication reminders, low-supply refill alerts, and heat warnings. Medication and refill notifications omit medication names, dosages, and quantities.
- **Biometrics / Face ID:** Used solely to unlock the app when you enable App Lock.
- **Files / Photos:** Used solely when you manually select an MRI report, lab PDF, or image to store in your local Health Vault.

---

## 5. Exports, Backups & Data Deletion

- **User-Initiated Exports:** When you export a **Neurologist Visit Prep PDF** (which can include profile, medications, adherence, symptom check-ins, MFIS-5 scores, COM-B fatigue helpers/barriers, flares, exercise logs, and cognitive checks) or **Symptom History CSV**, the file is generated locally and passed to your device's standard share sheet. You are in full control of where and with whom you share exported files.
- **Device Backups:** Android Auto Backup is disabled (`android:allowBackup="false"`), and iOS/Android secure keys use non-synchronizable device-only Keychain/Keystore protection. The app cleans up temporary PDF, CSV, and decrypted Vault copies after sharing. Android keeps a share copy briefly so the receiving app can read it. The app removes abandoned copies in its share cache the next time it opens.
- **Deleting Your Data:** You can delete individual medication logs, medications, symptom check-ins, morning check-ins, mood checks, flare entries, cognitive checks, exercise logs, appointments, contacts, and vault documents directly inside the app (Vault documents are zero-overwritten before removal). Uninstalling **MS Companion** permanently removes all locally stored app data from your device.

---

## 6. Children's Privacy

MS Companion does not knowingly collect any personal data from anyone, including children under 13, as no user data is collected or transmitted to us.

---

## 7. Changes & Contact

Updates to this Privacy Policy will be published in the project repository. For privacy questions or bug reports, please open an issue at:

- **Repository:** https://github.com/huangian98/ms_companion/issues

*(Note: This Privacy Policy is provided for repository and app-distribution transparency and does not constitute formal legal advice.)*
