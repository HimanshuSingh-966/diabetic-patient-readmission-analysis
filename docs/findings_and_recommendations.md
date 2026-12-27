# Findings & Recommendations
## Diabetic Patient Readmission Risk Analysis

**Data:** UCI Diabetes 130-US Hospitals (1999-2008), ~100,114 encounters after
cleaning (see README for cleaning steps and known limitations). Target:
30-day readmission. Baseline rate: 11.3%.

---

## 1. Prior Admission History — the Strongest Predictor

Readmission rate by number of prior inpatient admissions in the year before
the current encounter:

| Prior Admissions | Patients | Readmit Rate |
|---|---|---|
| None | 65,425 | 8.63% |
| 1-2 | 26,333 | 14.48% |
| 3+ | 6,836 | **26.20%** |

Patients with 3+ prior admissions are readmitted at roughly **3x the rate**
of first-time patients. This is the single clearest, strongest signal in the
dataset.

**Recommendation:** Flag patients with 2+ prior inpatient admissions for
case management review before discharge — proactive follow-up (home health
check-ins, medication reconciliation calls) should be prioritized for this
group specifically, not applied uniformly across all discharges.

---

## 2. Diagnosis — Diabetes as Primary Diagnosis Carries Highest Risk

848 raw ICD-9 diagnosis codes were grouped into 8 broad clinical categories
for this analysis (see Known Limitations in README for the tradeoff this
involved):

| Diagnosis Group | Readmit Rate |
|---|---|
| Diabetes | 13.54% |
| Injury | 12.52% |
| Other | 11.69% |
| Circulatory | 11.68% |
| Genitourinary | 11.02% |
| Digestive | 10.88% |
| Neoplasms | 10.57% |
| Respiratory | 10.04% |
| Musculoskeletal | 9.62% |

Patients whose primary diagnosis is diabetes itself (rather than a diabetes
complication showing up as a secondary condition) have the highest
readmission rate among all groups.

**Recommendation:** Patients admitted primarily for diabetes management
likely need stronger discharge education and glycemic-control follow-up,
rather than treating diabetes purely as a comorbidity note on other
diagnoses.

---

## 3. Length of Stay — Correlated, Likely Not Causal

| Stay Length | Readmit Rate |
|---|---|
| Short (1-3 days) | 9.94% |
| Medium (4-7 days) | 12.37% |
| Long (8+ days) | 13.72% |

Longer stays are associated with higher readmission rates. This is presented
as a correlation, not a recommendation to extend stays — the more likely
explanation is that both longer stays and higher readmission risk are driven
by the same underlying factor: case severity. Sicker patients stay longer
**and** are more likely to be readmitted; the stay length itself is probably
not the cause.

**Recommendation:** Use length of stay as a severity signal to flag patients
for enhanced discharge planning, rather than as something to shorten or
extend as an intervention on its own.

---

## 4. Age — A Counter-Intuitive Pattern

| Age Group | Readmit Rate |
|---|---|
| [20-30) | 14.39% |
| [80-90) | 12.41% |
| [70-80) | 12.03% |
| [90-100) | 11.54% |
| [30-40) | 11.37% |
| [60-70) | 11.33% |
| [40-50) | 10.81% |
| [50-60) | 9.83% |
| [10-20) | 6.62% |
| [0-10) | 1.56% (small sample, 64 patients — not reliable) |

Readmission risk does **not** increase steadily with age as might be assumed.
It peaks in the 20-30 bracket and declines through middle age before rising
again modestly in older groups.

**Hypothesis tested and rejected:** we tested whether this age pattern might
simply reflect older patients having more prior admissions (a confound).
Average prior-admission count was checked across age groups and does **not**
climb with age — it actually peaks in the 20-30 bracket (1.36 average) and
declines to roughly 0.6 for every group 50+. Age and prior-admission history
appear to be **independent** risk factors, not one explained by the other.

**Recommendation:** Do not assume elderly patients are automatically the
highest-risk group for readmission in this population. Younger adult diabetic
patients (20-30) warrant specific attention — possibly reflecting different
underlying causes (e.g., less-established disease management, lower
healthcare engagement) worth investigating further with qualitative review,
which is outside the scope of this dataset alone.

---

## Summary of Recommendations

1. Prioritize discharge case management for patients with 2+ prior inpatient
   admissions — the strongest and most actionable risk signal found.
2. Strengthen diabetes-specific discharge education for patients admitted
   primarily for diabetes management, not just as a secondary diagnosis note.
3. Treat length of stay as a severity indicator for discharge planning
   purposes, not as a lever to pull on its own.
4. Do not default to age-based risk assumptions — the 20-30 age group showed
   unexpectedly high readmission risk and deserves its own investigation
   rather than being deprioritized in favor of elderly-focused programs.
