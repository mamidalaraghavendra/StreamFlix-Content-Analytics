# StreamFlix — Content Analytics

**Data Analytics Portfolio Project | Python · MySQL · Power BI**  
**Analyst:** Raghavendra

## Project overview

StreamFlix is a fictional subscription streaming platform offering movies and TV shows across different countries, genres and subscription plans. This project analyses a supplied dataset to understand **viewing engagement, subscriber health, content performance, user experience and content investment**.

I completed the full analytics workflow: data validation and cleaning, exploratory data analysis (EDA), KPI calculations, 12 SQL analyses, an interactive five-page Power BI dashboard, and a short CEO management report.

> **Disclaimer:** This is an educational portfolio project using a fictional StreamFlix dataset. It does not represent live company results or employment at StreamFlix.

## Business questions

- Which genres and titles generate the highest watch hours?
- How active are subscribers, and where are the retention opportunities?
- How does viewing behaviour vary by content type, region and device?
- What do completion rates, star ratings and reviews reveal about the experience?
- How do StreamFlix Originals compare with licensed titles?
- Which genres produce more watch hours relative to recorded content costs?
- Which licensed titles are approaching expiry?

## Dataset

The project includes **979,000 records** across six linked datasets.

| Table | Records | Description |
|---|---:|---|
| `subscribers` | 15,000 | Subscriber profiles, plans, countries and activity status |
| `titles` | 9,000 | Catalogue details, genres, Original status, costs and licences |
| `watch_history` | 650,000 | Viewing sessions, watch duration, completion and devices |
| `ratings` | 130,000 | Subscriber star ratings (1–5) |
| `reviews` | 110,000 | Written reviews and sentiment |
| `watchlist` | 65,000 | Saved titles and whether they were marked as watched |
| **Total** | **979,000** | |

Tables are joined using `subscriber_id` and `title_id`.

## Tools and skills

| Tool | How I used it |
|---|---|
| **Python** (Pandas, NumPy, Matplotlib, Seaborn) | Data checks, cleaning, EDA, business KPIs and charts |
| **MySQL** | Relational data, joins, aggregation and 12 analytical queries |
| **Power BI & DAX** | Data modelling, KPI measures, slicers and interactive dashboards |
| **Jupyter Notebook** | Reproducible analysis and written explanations |

## Project workflow

### Phase 1 — Data cleaning and validation

I checked all six datasets for missing values, duplicates, invalid dates, numerical issues, business-rule violations and unmatched references between tables. I kept the original data separate from cleaned copies and documented the results.

Some missing values are expected: active accounts may have no `churn_date`, and Original titles may have no `license_expiry`.

**File:** `notebooks/Phase1_DataCleaning_Raghavendra.ipynb`  
**Notes:** `reports/Phase1_DataCleaning_Raghavendra.md`

### Phase 2 — Exploratory data analysis

I created **10 required charts** covering monthly engagement, top genres and markets, content types, subscriber plans, devices, age distribution, completion and review sentiment. I recorded business observations for each chart.

![Watch hours by genre](reports/charts/03_genre_watch_hours.png)

**File:** `notebooks/Phase2_EDA_Raghavendra.ipynb`  
**Charts:** `reports/charts/`

### Phase 3 — KPIs, SQL and cohort analysis

I calculated the **10 required business KPIs**, completed **12 SQL analytical queries**, and checked the findings across Python and MySQL. As a bonus, I analysed subscriber retention by signup cohort at **3, 6 and 12 months**.

![Cohort retention heatmap](reports/charts/11_cohort_retention_heatmap.png)

**File:** `notebooks/Phase3_KPIs_Raghavendra.ipynb`  
**SQL findings:** `reports/SQL_Business_Insights_Raghavendra.md`  
**SQL queries:** See `sql/`

### Phase 4 — Power BI dashboard and CEO report

I created a **five-page dashboard**, with KPI cards, interactive slicers, charts and business insights on every page.

| Page | Coverage |
|---|---|
| **1. Engagement Overview** | Watch-hours trends, subscriber health, completion and regional viewing |
| **2. Content Performance** | Genre watch hours, top titles, completion by genre |
| **3. Subscriber Insights** | Plan mix, subscriber geography, new signups by year/month |
| **4. Experience** | Device usage, ratings and review sentiment |
| **5. Catalogue & Investment** | Originals versus licensed content, content efficiency and licence expiries |

The year slicers support an annual overview and monthly details for a selected year.

**Dashboard:** `dashboard/Phase4_Dashboard_Raghavendra.pbix`  
**Management report:** `reports/Phase4_Report_Raghavendra.pdf`

## Key performance indicators

These values are for the full supplied dataset with no dashboard filters applied.

| KPI | Result |
|---|---:|
| Total watch hours | **3,333,467.73** |
| Total viewing sessions | **650,000** |
| Total subscribers | **15,000** |
| Active subscribers | **11,199** |
| Active subscriber rate | **74.66%** |
| Inactive subscriber share | **25.34%** |
| Average completion rate | **65.31%** |
| Estimated monthly recurring revenue | **$175,868.51** |
| Average monthly revenue per active subscriber | **$15.70** |
| Historical watch hours per active subscriber | **297.66** |
| Watchlist conversion | **46.23%** |
| Plays from the top 10% of titles | **30.99%** |
| Originals' share of watch hours | **27.17%** |

**Definitions:** The *inactive subscriber share* is a snapshot of account status and is **not a monthly churn rate**. Revenue is estimated from active subscription plan prices, not actual payment receipts. Watchlist conversion uses entries marked as watched.

## Key business findings

**1. Drama leads viewing, while TV shows drive most watch hours.** Drama generated **501,884.5 watch hours**, followed by Comedy (**423,149.1**) and Action (**393,171.9**). TV shows account for approximately **86.47%** of total watch hours.

**2. Subscriber retention and content discovery deserve attention.** Of 15,000 subscribers, **3,801 are inactive**. Only **46.23%** of saved watchlist entries are marked as watched, suggesting an opportunity to test better recommendations and reminders.

**3. Originals contribute more viewing than their catalogue share.** The catalogue includes **7,034 licensed titles (78.16%)** and **1,966 Originals (21.84%)**. Originals generate **27.17%** of watch hours. Animation ranks highest in watch hours per $1,000 of recorded content cost, but this is a viewing-efficiency indicator, **not a profit metric**.

## Recommendations

1. **Improve retention:** Review inactive subscribers by plan, tenure and viewing habits, and test focused re-engagement campaigns.
2. **Improve content discovery:** Test personalised suggestions and watchlist reminders; monitor conversion and watch time.
3. **Make evidence-based content decisions:** Compare genre demand, completion, cost and audience needs before investing.
4. **Plan licence renewals earlier:** Prioritise widely watched licensed titles approaching expiry.
5. **Optimise the main devices:** Smart TV (**34.1%**) and Mobile (**27.0%**) together account for **61.1%** of viewing sessions.

## Project folder structure

```text
StreamFlix-Content-Analytics/
├── README.md
├── dashboard/
│   └── Phase4_Dashboard_Raghavendra.pbix
├── data/
│   ├── raw/                         # Local source CSVs
│   └── processed/                   # Local cleaned CSVs
├── notebooks/
│   ├── Phase1_DataCleaning_Raghavendra.ipynb
│   ├── Phase2_EDA_Raghavendra.ipynb
│   └── Phase3_KPIs_Raghavendra.ipynb
├── reports/
│   ├── charts/                      # 10 EDA charts + cohort heatmap
│   ├── Phase1_DataCleaning_Raghavendra.md
│   ├── SQL_Business_Insights_Raghavendra.md
│   └── Phase4_Report_Raghavendra.pdf
└── sql/
    └── StreamFlix Analysis Raghavendra.sql
```

The structure above reflects the project folders. Match links and filenames to the files you publish, especially if Windows hides extensions.

## How to explore the analysis

1. Open the **Phase 1 notebook** to review cleaning and validation.
2. Open the **Phase 2 notebook** and `reports/charts/` to see the exploratory analysis.
3. Read the **Phase 3 notebook** and **SQL Business Insights** for the KPI calculations and business findings.
4. Open the **Power BI report** to explore all five dashboard pages. Refreshing its MySQL-backed model requires a compatible MySQL connection and access to the data.
5. Read the **CEO Management Report** for an executive summary and recommended actions.

To rerun the notebooks, use the original CSVs if you have permission to do so and update local input paths as needed.

## Limitations and responsible use

- The project uses supplied, **fictional** data rather than live StreamFlix operations.
- An inactive account proportion is **not the same as monthly churn**.
- Estimated recurring revenue is not confirmed revenue received.
- Viewing hours relative to recorded content costs do not measure profitability.
- The licence-expiry dashboard uses a **31 May 2026** reporting cutoff and examines **June 2026–May 2027**, not the next 12 months from today.
- The results describe patterns; they do not prove why customers behave a certain way.
- **Do not upload raw or processed datasets publicly without permission.** Check whether the `.pbix` file contains data that you are allowed to distribute.

---

**Prepared by Raghavendra**  
*Data Analyst Portfolio Project*
