-- ============================================================
-- Diabetic Patient Readmission Analysis
-- Source table: admissions (loaded from diabetic_cleaned.csv)
-- Database: hospital.db (SQLite)
-- Target variable: readmitted_flag (1 = readmitted within 30 days, 0 = not)
-- Baseline readmission rate: 11.3%
-- Note: diag_1_group, stay_bucket, and prior_admit_bucket are
-- pre-computed in Python (see notebooks/01_cleaning_and_analysis.ipynb)
-- rather than derived here, to keep bucketing logic visible as code.
-- ============================================================

-- Query 1: Readmission rate by diagnosis group
-- Business question: which broad medical conditions most often lead to
-- readmission within 30 days? Raw ICD-9 codes (diag_1) were grouped into
-- clinical categories (Circulatory, Respiratory, Diabetes, etc.) before
-- this query, since 848 raw codes are too granular to chart or trust
-- individually.
SELECT diag_1_group,
       COUNT(*) AS total_patients,
       SUM(readmitted_flag) AS readmitted_count,
       ROUND(SUM(readmitted_flag) * 100.0 / COUNT(*), 2) AS readmit_pct
FROM admissions
GROUP BY diag_1_group
ORDER BY readmit_pct DESC;


-- Query 2: Readmission rate by age group
-- Business question: are certain age groups disproportionately readmitted?
SELECT age,
       COUNT(*) AS total_patients,
       SUM(readmitted_flag) AS readmitted_count,
       ROUND(SUM(readmitted_flag) * 100.0 / COUNT(*), 2) AS readmit_pct
FROM admissions
GROUP BY age
ORDER BY age;


-- Query 3: Readmission rate by length of stay
-- Business question: does stay length (a proxy for case severity) relate
-- to readmission risk?
SELECT stay_bucket,
       COUNT(*) AS total_patients,
       SUM(readmitted_flag) AS readmitted_count,
       ROUND(SUM(readmitted_flag) * 100.0 / COUNT(*), 2) AS readmit_pct
FROM admissions
GROUP BY stay_bucket
ORDER BY readmit_pct DESC;


-- Query 4: Readmission rate by prior inpatient admission history
-- Business question: is readmission predictable from a patient's own
-- admission history in the year before this encounter?
SELECT prior_admit_bucket,
       COUNT(*) AS total_patients,
       SUM(readmitted_flag) AS readmitted_count,
       ROUND(SUM(readmitted_flag) * 100.0 / COUNT(*), 2) AS readmit_pct
FROM admissions
GROUP BY prior_admit_bucket
ORDER BY readmit_pct DESC;


-- Query 5: Does prior admission history increase with age? (confound check)
-- Tests whether age's apparent effect on readmission (Query 2) is actually
-- a proxy for prior-admission history (Query 4), rather than an independent
-- factor. Result: NOT supported — avg_prior_admissions peaks in the 20-30
-- age bracket and declines afterward, while readmit_pct stays relatively
-- flat across older age groups. Age and prior-admission count appear to be
-- independent risk factors, not causally linked as hypothesized.
SELECT age,
       ROUND(AVG(number_inpatient), 2) AS avg_prior_admissions,
       ROUND(SUM(readmitted_flag) * 100.0 / COUNT(*), 2) AS readmit_pct
FROM admissions
GROUP BY age
ORDER BY age;
