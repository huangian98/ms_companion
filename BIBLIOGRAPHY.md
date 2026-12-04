# Bibliography & Research Basis

This document maps each clinical or wellness feature in **MS Companion** to the academic research and clinical guidelines that informed its design.

---

## Feature-to-Research Mapping

| App Feature | Code Modules / Functions | Primary Research / Guideline Basis |
| :--- | :--- | :--- |
| **Cognitive Function & Brain Fog Baseline** | `CognitiveTestLogic` (`generateSymbolKey`, `calculateCognitiveScore`, `computeBaseline`, `assessBrainFog`), `CognitiveTestScreen` | SDMT (Smith, 1982); BICAMS (Langdon et al., 2012); SDMT validity in MS (Benedict et al., 2017); PDQ / PDQ-5 / MSQLI (Sullivan et al., 1990; Ritvo et al., 1997) |
| **Heat Warning (Uhthoff's Phenomenon)** | `HeatService.evaluate`, `HeatService.coolingTips`, `HeatBanner` | Uhthoff (1890); Davis et al. (2010); Frohman et al. (2013) |
| **MS Exercise & Mobility** | `curatedMsRoutines`, `ExerciseLogic.prioritizedRoutines`, `ExerciseScreen` | Latimer-Cheung et al. (2013); Kalb et al. (2020) |
| **Medicine Tracker & Site Rotation** | `MedicationLogic` (`recommendNextInjectionSite`, `calculateAdherencePercent`, `shouldNotifyRefill`), `MedicationsScreen` | Costello et al. (2008); Menzin et al. (2013) |
| **Fatigue & Energy ("Spoon") Pacing** | `PacingCard`, `SymptomsScreen`, `lowSpoonModeProvider` | Mathiowetz et al. (2005); Krupp et al. (2010); Miserandino (2003) |

---

## 1. Cognitive Function & Brain Fog Baseline

**Where used:**
- [cognitive_test_logic.dart](lib/features/symptoms/cognitive_test_logic.dart) — `CognitiveTestLogic.generateSymbolKey`, `calculateCognitiveScore`, `computeBaseline`, `assessBrainFog`, `pdq5Questions`
- [cognitive_test_screen.dart](lib/features/symptoms/cognitive_test_screen.dart) — 30-second symbol-digit check, PDQ-5 items, personal baseline tracking, and over-time score chart

**Research Basis:**
- **Symbol Digit Modalities Test (SDMT) & BICAMS:** Processing speed is one of the earliest and most sensitive cognitive domains affected in MS. The Brief International Cognitive Assessment for MS (BICAMS) recommends the SDMT as the primary rapid screening measure of information processing speed. Symbol-to-digit keys are re-ordered between sessions (`generateSymbolKey(previousKey: ...)`) to minimize practice/muscle-memory effects.
- **Perceived Deficits Questionnaire (PDQ-5 / MSQLI):** Subjective cognitive complaints ("brain fog") frequently correlate with fatigue, mood, and daily functioning even when brief clinical tasks vary. The 5-item PDQ-5 from the Multiple Sclerosis Quality of Life Inventory (MSQLI) captures attention/concentration, retrospective memory, prospective memory, planning/organization, and mental slowing/word-finding.

> [!NOTE]
> The in-app 30-second symbol-digit check and composite 0–100 **Cognitive Score** are self-tracking adaptations inspired by these instruments for longitudinal personal comparison, not licensed clinical or diagnostic replacements.

**References:**
1. Smith, A. (1982). *Symbol Digit Modalities Test (SDMT) Manual*. Western Psychological Services.
2. Langdon, D. W., Amato, M. P., Boringa, J., et al. (2012). Recommendations for a Brief International Cognitive Assessment for Multiple Sclerosis (BICAMS). *Multiple Sclerosis Journal*, 18(6), 891–898.
3. Benedict, R. H. B., DeLuca, J., Phillips, G., LaRocca, N., Hudson, L. D., & Rudick, R. (2017). Validity of the Symbol Digit Modalities Test as a cognition performance outcome measure for multiple sclerosis. *Multiple Sclerosis Journal*, 23(5), 721–733.
4. Sullivan, M. J. L., Edgley, K., & Dehoux, E. (1990). A survey of multiple sclerosis: I. Perceived cognitive problems and compensatory strategy use. *Canadian Journal of Rehabilitation*, 4(2), 99–105.
5. Ritvo, P. G., Fischer, J. S., Miller, D. M., Andrews, H., Paty, D. W., & LaRocca, N. G. (1997). *Multiple Sclerosis Quality of Life Inventory (MSQLI): A User's Manual*. National Multiple Sclerosis Society.

---

## 2. Heat Sensitivity & Uhthoff's Phenomenon

**Where used:**
- [heat_service.dart](lib/features/heat/heat_service.dart) — `HeatService.evaluate`, `HeatService.coolingTips`, `HeatService.fetchCurrentWeather`
- [heat_banner.dart](lib/features/heat/heat_banner.dart) — Live ambient & apparent ("feels like") threshold alerts

**Research Basis:**
- Even modest rises in core body temperature or warm/humid ambient conditions can temporarily slow nerve conduction along demyelinated axons (Uhthoff's phenomenon), triggering transient worsening of fatigue, vision, cognition, or motor symptoms.
- Pre-cooling, cold fluid intake, and pacing activity during cooler parts of the day are evidence-supported non-pharmacological strategies for heat-sensitive MS symptoms.

**References:**
6. Uhthoff, W. (1890). Untersuchungen über die bei der multiplen Herdsklerose vorkommenden Augenstörungen. *Archiv für Psychiatrie und Nervenkrankheiten*, 21, 55–116.
7. Davis, S. L., Wilson, T. E., White, A. T., & Frohman, E. M. (2010). Thermoregulation in multiple sclerosis. *Journal of Applied Physiology*, 109(5), 1531–1537.
8. Frohman, T. C., Davis, S. L., Beh, S., Greenberg, B. M., Remington, G., & Frohman, E. M. (2013). Uhthoff's phenomena in MS—clinical features and pathophysiology. *Nature Reviews Neurology*, 9(9), 535–540.

---

## 3. MS Exercise, Mobility & Cooling Adaptation

**Where used:**
- [exercise_catalog.dart](lib/features/exercise/exercise_catalog.dart) — `curatedMsRoutines`, `ExerciseLogic.prioritizedRoutines`, `ExerciseLogic.weeklyActiveMinutes`
- [exercise_screen.dart](lib/features/exercise/exercise_screen.dart) — Guided timer with seated modifications, rest breaks, and heat/low-spoon prioritization

**Research Basis:**
- Regular, appropriately paced aerobic, resistance, balance, and flexibility training is safe for people with MS and improves mobility, fatigue, strength, and quality of life.
- Clinical MS exercise guidelines emphasize individualized adaptations (seated/chair options, rest intervals, and cooling strategies) to accommodate fluctuating fatigue, balance impairment, and heat sensitivity.

**References:**
9. Latimer-Cheung, A. E., Martin Ginis, K. A., Hicks, A. L., et al. (2013). Development of evidence-informed physical activity guidelines for adults with multiple sclerosis. *Archives of Physical Medicine and Rehabilitation*, 94(9), 1829–1836.
10. Kalb, R., Brown, T. R., Coote, S., et al. (2020). Exercise and lifestyle physical activity recommendations for people with multiple sclerosis throughout the disease course. *Multiple Sclerosis Journal*, 26(12), 1459–1469.

---

## 4. Medication Adherence, Site Rotation & Supply Tracking

**Where used:**
- [medication_logic.dart](lib/features/medications/medication_logic.dart) — `MedicationLogic.recommendNextInjectionSite`, `computeNextDue`, `calculateAdherencePercent`, `shouldNotifyRefill`
- [medications_screen.dart](lib/features/medications/medications_screen.dart) — Multi-schedule tracking, site rotation prompts, and low-supply refill alerts

**Research Basis:**
- Consistent adherence to Disease-Modifying Therapies (DMTs) is strongly associated with reduced relapse rates and lower healthcare utilization in MS; common barriers include forgetting doses, injection-site reactions, and refill gaps.
- Systematic injection-site rotation across distinct anatomical zones reduces localized skin reactions and lipoatrophy in injectable MS therapies.

**References:**
11. Costello, K., Kennedy, P., & Scanzillo, J. (2008). Recognizing nonadherence in patients with multiple sclerosis and maintaining treatment success in the long term. *Medscape Journal of Medicine*, 10(9), 225.
12. Menzin, J., Caon, C., Nichols, C., White, L. A., Friedman, M., & Pill, M. W. (2013). Narrative review of the literature on adherence to disease-modifying therapies among patients with multiple sclerosis. *Journal of Managed Care Pharmacy*, 19(1 Suppl A), S24–S40.

---

## 5. Fatigue, Energy Conservation & Spoon Pacing

**Where used:**
- [pacing_widget.dart](lib/features/pacing/pacing_widget.dart) — `PacingCard` (daily Spoon budget & hydration tracking)
- [symptoms_screen.dart](lib/features/symptoms/symptoms_screen.dart) — Daily fatigue/brain fog/trigger check-ins
- [app_theme.dart](lib/core/theme/app_theme.dart) — `AppTheme.lowSpoonHighContrast` (Low-Spoon / Flare Mode)

**Research Basis:**
- Energy conservation education—pacing activities, prioritizing tasks, and taking planned rest breaks—has been shown in randomized trials to reduce fatigue impact and improve quality of life in MS.
- The "Spoon" unit implements Christine Miserandino's widely adopted chronic-illness pacing metaphor as an intuitive daily energy budget.

**References:**
13. Mathiowetz, V. G., Finlayson, M. L., Matuska, K. M., Chen, H. Y., & Luo, P. (2005). Randomized controlled trial of an energy conservation course for persons with multiple sclerosis. *Multiple Sclerosis Journal*, 11(5), 592–601.
14. Krupp, L. B., Serafin, D. J., & Christodoulou, C. (2010). Multiple sclerosis-associated fatigue. *Expert Review of Neurotherapeutics*, 10(9), 1437–1447.
15. Miserandino, C. (2003). The Spoon Theory. *ButYouDontLookSick.com*.

---

## Disclaimer

This bibliography summarizes the scientific literature that informed **MS Companion**'s tracking and self-management features. **MS Companion** is not a medical device and does not provide clinical diagnosis, treatment, or medical advice.
