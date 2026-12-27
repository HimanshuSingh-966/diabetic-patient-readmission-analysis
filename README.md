# Diabetic Patient Readmission Risk Analysis

## Problem
Hospital readmissions within 30 days are costly and, in the US, penalized under
Medicare's Hospital Readmissions Reduction Program. This project analyzes real
inpatient diabetes encounter data to identify which patient and encounter
characteristics are most associated with 30-day readmission, and what a
hospital could act on to reduce it.

## Data Source
- Dataset: Diabetes 130-US Hospitals for Years 1999-2008
- Citation: Strack, B., DeShazo, J.P., Gennings, C., Olmo, J.L., Ventura, S.,
  Cios, K.J., & Clore, J. (2014). Diabetes 130-US Hospitals for Years 1999-2008
  [Dataset]. UCI Machine Learning Repository. https://doi.org/10.24432/C5230J
- Source link: https://archive.ics.uci.edu/dataset/296/diabetes+130-us+hopitals+for+years+1999-2008
- ~101,766 inpatient encounters, 2 files: `diabetic_data.csv` (main data) and
  `IDS_mapping.csv` (lookup tables for 3 coded ID fields)
- Raw files are not included in this repo due to size. Download directly from
  the link above.

## Pipeline
1. **Loading & profiling** — loaded both CSVs, checked dtypes, checked for
   missing values (including disguised placeholders, see Known Limitations)
2. **Cleaning** — dropped unusable/irrelevant columns, recoded missing values
   as explicit categories where appropriate, dropped expired-patient
   encounters (cannot be readmitted), decoded 3 ID columns via lookup tables
3. **Feature engineering** — grouped 848 raw ICD-9 diagnosis codes into 8
   broad clinical categories, bucketed length of stay and prior admission
   count, created a binary 30-day readmission target
   (`notebooks/01_cleaning_and_analysis.ipynb`)
4. **SQL Analysis** — loaded cleaned data into SQLite, ran 5 queries to test
   specific hypotheses about readmission drivers (`sql/queries.sql`)
5. **Dashboard** — built an interactive Tableau dashboard with cross-filtering
   across all 4 main views (`dashboards/`, live link below)

## Key Findings
- **Prior admission history is the strongest single predictor**: 26.2%
  readmission rate for patients with 3+ prior inpatient admissions, vs 8.6%
  for first-time patients — roughly a 3x spread
- **Diabetes as primary diagnosis** shows the highest readmission rate among
  diagnosis groups (13.54%), ahead of Injury (12.52%) and Circulatory (11.68%)
- **Length of stay correlates with readmission** (9.94% short stays → 13.72%
  long stays), though this likely reflects case severity rather than a causal
  effect of stay length itself
- **Age shows a non-monotonic, counter-intuitive pattern**: readmission risk
  peaks in the 20-30 age bracket (14.39%), not among elderly patients as
  commonly assumed, and a hypothesis that this was explained by older patients
  having more prior admissions was tested and **not supported** — age and
  prior-admission count appear to be independent risk factors
- Full detail and recommendations in `docs/findings_and_recommendations.md`

## Known Limitations
- `weight` was excluded from analysis despite being clinically relevant,
  because it was 96.9% missing and the missingness itself is non-random
  (weight is not routinely recorded except in specific clinical contexts),
  making the available subset unrepresentative.
- `payer_code` was excluded as irrelevant to the clinical readmission question
  this analysis addresses.
- Diagnosis analysis uses 8 broad ICD-9 category groupings rather than
  individual diagnosis codes, due to the impracticality of charting/trusting
  rates across 848 distinct raw codes at this project's scope.

## Dashboard

[![Dashboard Preview](https://public.tableau.com/static/images/Di/DiabeticPatientReadmissionRiskAnalysis/Dashboard1/1.png)](https://public.tableau.com/views/DiabeticPatientReadmissionRiskAnalysis/Dashboard1)

*Click the image above to open the live, interactive dashboard on Tableau
Public. Click any bar on any chart to cross-filter the other three.*

## How to Reproduce
1. Download `diabetic_data.csv` and `IDS_mapping.csv` from the UCI link above
   into `data/raw/`
2. Run `notebooks/01_cleaning_and_analysis.ipynb` to clean, engineer features,
   and produce `diabetic_cleaned.csv`
3. Load the cleaned CSV into SQLite and run `sql/queries.sql` to reproduce the
   5 analysis queries
4. Load `diabetic_cleaned.csv` directly into Tableau to rebuild the
   interactive dashboard (charts use live aggregation, not pre-computed
   query outputs)

## Tools Used
SQL (SQLite), Python (pandas), Tableau Public
