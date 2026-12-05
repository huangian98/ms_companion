# Bibliography & Research Basis

This document maps each clinical or wellness feature in **MS Companion** to the academic research and clinical guidelines that informed its design.

---

## Feature-to-Research Mapping

| App Feature | Code Modules / Functions | Primary Research / Guideline Basis |
| :--- | :--- | :--- |
| **Cognitive Function & Brain Fog Baseline** | `CognitiveTestLogic` (`generateSymbolKey`, `calculateCognitiveScore`, `computeBaseline`, `assessBrainFog`), `CognitiveTestScreen` | SDMT (Smith, 1982); BICAMS (Langdon et al., 2012); SDMT validity in MS (Benedict et al., 2017); PDQ / PDQ-5 / MSQLI (Sullivan et al., 1990; Ritvo et al., 1997) |
| **Heat Warning (Uhthoff's Phenomenon)** | `HeatService.evaluate`, `HeatService.coolingTips`, `HeatService.searchCities`, `HeatBanner` | Uhthoff (1890); Davis et al. (2010); Frohman et al. (2013) |
| **MS Exercise, Mobility & MBCT Relief** | `curatedMsRoutines`, `ExerciseLogic` (`prioritizedRoutines`, `mindfulnessRoutines`), `ExerciseScreen` | Latimer-Cheung et al. (2013); Kalb et al. (2020); Grossman et al. (2010) |
| **Medicine Tracker & Site Rotation** | `MedicationLogic` (`recommendNextInjectionSite`, `calculateAdherencePercent`, `shouldNotifyRefill`), `MedicationsScreen` | Costello et al. (2008); Menzin et al. (2013) |
| **Fatigue, COM-B, Circadian & Energy Pacing** | `PacingCard`, `PacingLogic` (`TaskPriority`, `deferrableTasks`, `buildSupportTemplates`), `FatigueFactorsLogic`, `CircadianFatigueLogic`, `MfisLogic`, `MfisScreen`, `lowSpoonModeProvider` | Giunti et al. (2018, PMID: 29500159); Giunti et al. (2020, PMC7435635); Silverman et al. (2024, PMC11667032); Michie et al. (2011, COM-B); Mathiowetz et al. (2005); Krupp et al. (2010); MFIS-5 / MSQLI (Ritvo et al., 1997); Miserandino (2003) |
| **Morning Sleep Diary & Sleep Quality** | `MorningCheckInLogic`, `MorningCheckInScreen`, `DailyMissionsLogic` | Carney et al. (2012, Consensus Sleep Diary); Snyder et al. (2018, Single-Item Sleep Quality Scale); Braley & Boudreau (2016) |
| **Companion Missions & Behavioral Encouragement** | `PetDialogueBank`, `DailyMissionsLogic`, `CompanionLogic`, `InteractivePetStage`, `CompanionScreen` | Nery-Hurwit et al. (2018); Neff (2003); Grossman et al. (2010); van Kessel et al. (2008); Pakenham et al. (2018); Fredrickson (2001); Emmons & McCullough (2003) |
| **Mood & Anxiety Screening (PHQ-2 / GAD-2)** | `MoodScreenerLogic`, `MoodScreenerScreen`, `ReportService.buildNeurologistVisitPdf` | Heesen et al. (2023, PMC10687804); Kroenke et al. (2003, 2007, 2009) |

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
- [heat_service.dart](lib/features/heat/heat_service.dart) — `HeatService.evaluate`, `HeatService.coolingTips`, `HeatService.searchCities`, `HeatService.fetchCurrentWeather` (with local `timezone=auto` daily peak evaluation)
- [heat_banner.dart](lib/features/heat/heat_banner.dart) — Live ambient & apparent ("feels like") threshold alerts, active location indicator, and city search/disambiguation settings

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

## 5. Fatigue, COM-B Self-Management, Energy Budgeting & MFIS-5

**Where used:**
- [pacing_widget.dart](lib/features/pacing/pacing_widget.dart) & [pacing_logic.dart](lib/features/pacing/pacing_logic.dart) — Stamina/Spoon Task Planner, Physical/Cognitive load tags, `TaskPriority` (`Must`/`Should`/`Could`), `deferrableTasks` nudges, Expected vs. Actual effort calibration, and `buildSupportTemplates` 1-tap invisible-fatigue communication templates
- [fatigue_factors_logic.dart](lib/features/symptoms/fatigue_factors_logic.dart) & [report_service.dart](lib/features/reports/report_service.dart) — COM-B fatigue facilitators (helpers) & barriers logged during check-ins and summarized in Neurologist Visit Prep reports
- [mfis_screen.dart](lib/features/symptoms/mfis_screen.dart) & [mfis_logic.dart](lib/features/symptoms/mfis_logic.dart) — Validated 5-item Modified Fatigue Impact Scale (MFIS-5)
- [companion_screen.dart](lib/features/companion/companion_screen.dart) & [companion_logic.dart](lib/features/companion/companion_logic.dart) — Zero-guilt Flare Shields, self-care quests, and achievements
- [dashboard_screen.dart](lib/features/dashboard/dashboard_screen.dart) — Daily fatigue/brain fog/trigger check-ins
- [app_theme.dart](lib/core/theme/app_theme.dart) — `AppTheme.lowSpoonHighContrast` (Low-Spoon / Flare Mode)

**Research Basis:**
- **Gamified mHealth Energy Budgeting (*More Stamina*):** Giunti et al. (2018, 2020) demonstrated through user-centered "Research Through Design" that framing energy pacing as daily "Stamina Credits" attached to planned physical/cognitive tasks—combined with expected vs. actual effort feedback, positive gamification, and communication aids for invisible fatigue—supports MS fatigue self-management.
- **Long-Term MS Fatigue Self-Management & COM-B Factors:** Silverman et al. (2024) identified key long-term facilitators (prioritizing tasks, planned rest breaks, companion/family help, cooling, positive boundaries) and barriers (heat, comorbid pain, overscheduling, poor sleep, stress) mapped to the Capability, Opportunity, and Motivation (**COM-B**) behavior model (Michie et al., 2011).
- **Energy Conservation & MFIS-5:** Structured energy conservation pacing reduces MS fatigue impact (Mathiowetz et al., 2005), while the 5-item Modified Fatigue Impact Scale (MFIS-5, Ritvo et al., 1997) captures physical, cognitive, and psychosocial fatigue impact for clinical tracking.
- **Spoon Theory:** The "Spoon" unit adopts Christine Miserandino's widely recognized chronic-illness pacing metaphor.

**References:**
13. Giunti, G., Mylonopoulou, V., & Rivera Romero, O. (2018). More Stamina, a Gamified mHealth Solution for Persons with Multiple Sclerosis: Research Through Design. *JMIR mHealth and uHealth*, 6(3), e51. (PMID: 29500159; PMCID: PMC5856928)
14. Giunti, G., et al. (2020). Evaluation of More Stamina, a Mobile App for Fatigue Management in Persons with Multiple Sclerosis: Protocol for a Feasibility, Acceptability, and Usability Study. *JMIR Research Protocols*, 9(8), e18196. (PMCID: PMC7435635)
15. Silverman, S. C., Yang, B., Mata-Greve, F., Sajeev, N., Samiee, S., Norton, J., & Hugos, C. L. (2024). Multiple Sclerosis Fatigue Self-Management: Strategies and Influencing Factors 5 Years After a Multimodal Intervention. *International Journal of MS Care*, 26, 297–304. (PMID: 39719964; PMCID: PMC11667032)
16. Michie, S., van Stralen, M. M., & West, R. (2011). The behaviour change wheel: A new method for characterising and designing behaviour change interventions (COM-B framework). *Implementation Science*, 6, 42.
17. Mathiowetz, V. G., Finlayson, M. L., Matuska, K. M., Chen, H. Y., & Luo, P. (2005). Randomized controlled trial of an energy conservation course for persons with multiple sclerosis. *Multiple Sclerosis Journal*, 11(5), 592–601.
18. Krupp, L. B., Serafin, D. J., & Christodoulou, C. (2010). Multiple sclerosis-associated fatigue. *Expert Review of Neurotherapeutics*, 10(9), 1437–1447.
19. Miserandino, C. (2003). The Spoon Theory. *ButYouDontLookSick.com*.

---

## 6. Morning Sleep Diary, Quality, Energy & Readiness

**Where used:**
- [morning_checkin_logic.dart](lib/features/symptoms/morning_checkin_logic.dart) — `MorningCheckInLogic.calculateSleepMetrics`, `buildReadinessSummary`, `prefersGentleMissions`, MS sleep disruptors
- [morning_checkin_screen.dart](lib/features/symptoms/morning_checkin_screen.dart) — Morning Check-In form with bedtime/wake-time, sleep onset latency, nighttime awakenings, 1–5 sleep quality & restorativeness, energy/readiness scales, and optional to-dos synced with [daily_missions_logic.dart](lib/features/companion/daily_missions_logic.dart)

**Research Basis:**
- **Consensus Sleep Diary – Morning Version (CSD-M):** International consensus instrument for prospective morning self-monitoring within ~1 hour of waking, capturing bedtime, sleep onset latency (SOL), awakenings, wake after sleep onset (WASO), wake time, subjective sleep quality, and derived sleep efficiency (`Total Sleep Time / Time in Bed`).
- **Single-Item Sleep Quality Scale (SQS):** Brief global patient-reported sleep quality measure validated against multi-item instruments (PSQI/MQI) to minimize respondent fatigue burden in daily tracking.
- **MS Sleep Disturbances:** Nocturia, spasticity, pain/tingling, overheating, and racing thoughts frequently fragment sleep in MS and compound next-day fatigue and cognitive fog; lower morning readiness gently prioritizes lower-demand recovery missions in `DailyMissionsLogic`.

**References:**
20. Carney, C. E., Buysse, D. J., Ancoli-Israel, S., et al. (2012). The Consensus Sleep Diary: Standardizing Prospective Sleep Self-Monitoring. *Sleep*, 35(2), 287–302.
21. Snyder, E., Cai, B., DeMuro, C., Morrison, M. F., & Ball, W. (2018). A New Single-Item Sleep Quality Scale: Results of Psychometric Evaluation in Patients With Chronic Primary Insomnia and Depression. *Journal of Clinical Sleep Medicine*, 14(11), 1849–1857.
22. Braley, T. J., & Boudreau, E. A. (2016). Sleep Disorders in Multiple Sclerosis. *Current Neurology and Neuroscience Reports*, 16(5), 50.

---

## 7. Companion Missions & Psychological/Behavioral Encouragement

**Where used:**
- [pet_dialogue_bank.dart](lib/features/companion/pet_dialogue_bank.dart) — `PetDialogueBank` (110+ context-aware MS self-management, mindfulness, CBT/ACT, self-compassion, Uhthoff heat, sleep, and positive psychology lines with topic & citation metadata)
- [daily_missions_logic.dart](lib/features/companion/daily_missions_logic.dart) — Everyday micro-missions across Hydration & Relief, Kindness & Connection, Playful Joy, and Mindful Calm, tuned to morning readiness and gentle pacing
- [interactive_pet_stage.dart](lib/features/companion/interactive_pet_stage.dart) — Displays spoken lines alongside their behavioral/clinical evidence label across petting, feeding, resting, morning sleep fatigue, flare/low-spoon, and heat contexts

**Research Basis:**
- **Self-Compassion & Resilience in MS:** Self-compassion mediates resilience and positively predicts health-related quality of life in adults with MS (Nery-Hurwit et al., 2018; Neff, 2003).
- **Mindfulness, CBT & ACT in MS Fatigue:** Randomized controlled trials support mindfulness-based stress reduction for reducing MS fatigue and depression (Grossman et al., 2010), cognitive behavioral therapy for fatigue severity and pacing boom-and-bust cycles (van Kessel et al., 2008), and Acceptance and Commitment Therapy (ACT) for values-aligned psychological flexibility and illness adaptation (Pakenham et al., 2018).
- **Positive Emotions, Gratitude & Everyday Micro-Missions:** Brief positive affect, small acts of kindness, playful curiosity, and gratitude practices broaden moment-to-moment coping resources and inform the non-clinical everyday micro-missions in `DailyMissionsLogic` (Fredrickson, 2001; Emmons & McCullough, 2003).

**References:**
23. Nery-Hurwit, M., Yun, J., & Ebbeck, V. (2018). Examining the roles of self-compassion and resilience on health-related quality of life for individuals with Multiple Sclerosis. *Disability and Health Journal*, 11(2), 256–261.
24. Neff, K. D. (2003). The development and validation of a scale to measure self-compassion. *Self and Identity*, 2(3), 223–250.
25. Grossman, P., Kappos, L., Gensicke, H., et al. (2010). MS quality of life, depression, and fatigue improve after mindfulness training: a randomized trial. *Neurology*, 75(13), 1141–1149.
26. van Kessel, K., Moss-Morris, R., Willoughby, E., Chalder, T., Johnson, M. H., & Robinson, E. (2008). A randomized controlled trial of cognitive behavior therapy for multiple sclerosis fatigue. *Psychosomatic Medicine*, 70(2), 205–213.
27. Pakenham, K. I., Mawdsley, M., Brown, F. L., & Burton, N. W. (2018). Pilot evaluation of a resilience training program for people with multiple sclerosis: READY for MS. *Rehabilitation Psychology*, 63(1), 29–42.
28. Fredrickson, B. L. (2001). The role of positive emotions in positive psychology: The broaden-and-build theory of positive emotions. *American Psychologist*, 56(3), 218–226.
29. Emmons, R. A., & McCullough, M. E. (2003). Counting blessings versus burdens: An experimental investigation of gratitude and subjective well-being in daily life. *Journal of Personality and Social Psychology*, 84(2), 377–389.

---

## 8. Invisible Mood & Anxiety Screening (PHQ-2 / GAD-2) & Circadian/MBCT Relief

**Where used:**
- [mood_screener_logic.dart](lib/features/symptoms/mood_screener_logic.dart) & [mood_screener_screen.dart](lib/features/symptoms/mood_screener_screen.dart) — Ultra-brief 4-item PHQ-4 (`PHQ-2` depression + `GAD-2` anxiety) self-check with elevated `>=3` clinical guidance and [report_service.dart](lib/features/reports/report_service.dart) Neurologist Visit Prep PDF export
- [circadian_fatigue_logic.dart](lib/features/symptoms/circadian_fatigue_logic.dart) & [dashboard_screen.dart](lib/features/dashboard/dashboard_screen.dart) — Time-of-day (`Morning`, `Afternoon`, `Evening`, `Night`) fatigue bucketing & Afternoon Dip detection
- [exercise_catalog.dart](lib/features/exercise/exercise_catalog.dart) & [exercise_screen.dart](lib/features/exercise/exercise_screen.dart) — Zero-spoon, audio-free MBCT pain & stress relief body scans with 4-2-6 visual breath pacer

**Research Basis:**
- **mHealth Evidence for Invisible MS Symptoms & Clinical Integration:** Heesen et al. (2023) systematically reviewed 13 randomized controlled trials of mHealth interventions in MS, finding the strongest positive evidence for targeting invisible symptoms—especially depression and fatigue—while emphasizing smoother integration into clinical neurology workflows.
- **Ultra-Brief PHQ-4 (PHQ-2 / GAD-2) Screening:** Validated ultra-brief 2-item depression and 2-item anxiety subscales (`>=3` cutoff per subscale) minimize questionnaire fatigue while surfacing mood/anxiety concerns for specialist discussion.
- **MBCT & Circadian Symptom Tracking:** Mindfulness-based cognitive body scans support acceptance and nervous-system softening for comorbid pain and psychological distress, while bucketing check-ins by time of day helps uncover afternoon fatigue dips for proactive pacing.

**References:**
30. Heesen, C., Bruce, J., Gearing, R., Kasper, J., Fischer, K., et al. (2023). Mobile health interventions for people with multiple sclerosis: systematic review of randomized controlled trials. *Multiple Sclerosis Journal*, 29(11–12). (PMCID: PMC10687804)
31. Kroenke, K., Spitzer, R. L., & Williams, J. B. W. (2003). The Patient Health Questionnaire-2: Validity of a Two-Item Depression Screener. *Medical Care*, 41(11), 1284–1292.
32. Kroenke, K., Spitzer, R. L., Williams, J. B. W., Monahan, P. O., & Löwe, B. (2007). Anxiety Disorders in Primary Care: Prevalence, Impairment, Comorbidity, and Detection (GAD-2). *Annals of Internal Medicine*, 146(5), 317–325.
33. Kroenke, K., Spitzer, R. L., Williams, J. B. W., & Löwe, B. (2009). An Ultra-Brief Screening Scale for Anxiety and Depression: The PHQ–4. *Psychosomatics*, 50(6), 613–621.

---

## Disclaimer

This bibliography summarizes the scientific literature that informed **MS Companion**'s tracking and self-management features. **MS Companion** is not a medical device and does not provide clinical diagnosis, treatment, or medical advice.
