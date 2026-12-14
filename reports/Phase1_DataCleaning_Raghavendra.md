# StreamFlix — Phase 1 Data Quality Report

**Project:** StreamFlix Content Analytics  
**Analyst:** Raghavendra  
**Dataset:** 6 interconnected tables, 979,000 records

## 1. Objective

The objective of Phase 1 was to assess the quality of all six datasets and prepare reliable data for exploratory analysis, business KPI calculations, cohort retention analysis, and Power BI reporting.

## 2. Data Quality Findings

All 979,000 records were successfully loaded and profiled across 62 columns.

Only two columns contained missing values:

- `churn_date`: 11,199 missing values (74.66%), consistent with active subscribers.
- `license_expiry`: 1,966 missing values (21.84%), consistent with original content.

No exact duplicates, duplicate primary keys, or missing primary keys were identified.

All eight date columns were validated, with zero invalid date values. Date columns were converted to appropriate datetime types.

All nine business-rule checks passed, covering account churn consistency, viewing duration limits, completion percentages, review sentiment, and licence expiry.

Foreign-key validation also passed across watch history, ratings, reviews, and watchlist, with no orphan subscriber or title references.

## 3. Cleaning Actions

No records needed to be deleted or imputed. Valid missing values were preserved, and date columns were converted for subsequent analysis.

The six validated datasets were prepared for export to `data/processed/`.

## 4. Conclusion

The StreamFlix datasets passed all performed quality checks and are suitable for the next phase of analysis.

One reporting consideration remains: viewing records end in May 2026, while some churn records extend into June 2026. A consistent reporting cutoff should be established before calculating churn and cohort retention metrics.