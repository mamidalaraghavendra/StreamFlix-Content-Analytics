
# StreamFlix — SQL Business Insights

**Project:** StreamFlix Content Analytics  
**Analyst:** Raghavendra  
**Database:** streamflix_content_analytics  
**Total SQL Queries:** 12

---

## Q1: Top Genres by Total Watch Hours

### SQL Query

```sql
SELECT
    t.primary_genre,
    ROUND(SUM(w.watch_duration_min) / 60.0, 1) AS watch_hours,
    COUNT(*) AS plays
FROM watch_history w
JOIN titles t
    ON t.title_id = w.title_id
GROUP BY t.primary_genre
ORDER BY watch_hours DESC;
```

### Business Observation

Drama is the leading genre on StreamFlix, generating 501,884.5 watch hours across 95,624 viewing sessions. Comedy and Action rank second and third, showing that these genres contribute substantially to platform engagement.

These findings can help guide content acquisition and recommendation strategies.

---

## Q2: Content-Origin Countries and Watch-Hours Efficiency

### SQL Query

```sql
SELECT
    t.country,
    ROUND(SUM(w.watch_duration_min) / 60.0, 1)
        AS watch_hours,
    COUNT(DISTINCT t.title_id)
        AS titles,
    ROUND(
        SUM(w.watch_duration_min) / 60.0
        / COUNT(DISTINCT t.title_id),
        1
    ) AS hours_per_title
FROM watch_history w
JOIN titles t
    ON t.title_id = w.title_id
GROUP BY t.country
ORDER BY watch_hours DESC;
```

### Business Observation

The United States leads content-origin markets with 822,684.7 watch hours, followed by India with 464,337.8 hours.

However, Australia achieves the highest average watch hours per watched title at 473.0, suggesting strong engagement relative to its smaller content selection.

This highlights the importance of evaluating both total viewing demand and content efficiency when making acquisition decisions.

---

## Q3: Engagement by Release Year

### SQL Query

```sql
SELECT
    t.release_year,
    COUNT(DISTINCT t.title_id) AS titles,
    ROUND(
        SUM(w.watch_duration_min) / 60.0, 1
    ) AS watch_hours,
    ROUND(
        SUM(w.watch_duration_min) / 60.0
        / COUNT(DISTINCT t.title_id), 1
    ) AS hours_per_title
FROM watch_history w
JOIN titles t
    ON t.title_id = w.title_id
GROUP BY t.release_year
ORDER BY t.release_year;
```

### Business Observation

Content released in 2026 generated the highest total viewing time, with approximately 924,825 watch hours across 2,179 watched titles.

However, 2025 releases achieved higher average watch hours per title (483.9) than 2026 releases (424.4).

This indicates that total engagement depends partly on catalogue size, and content performance should also be evaluated on a per-title basis.

---

## Q4: Movies vs. TV Shows

### SQL Query

```sql
SELECT
    t.type,
    ROUND(
        SUM(w.watch_duration_min) / 60.0, 1
    ) AS watch_hours,
    COUNT(*) AS plays,
    ROUND(
        AVG(w.completion_pct), 1
    ) AS avg_completion_pct
FROM watch_history w
JOIN titles t
    ON t.title_id = w.title_id
GROUP BY t.type
ORDER BY watch_hours DESC;
```

### Business Observation

TV Shows generate 86.47% of StreamFlix's total watch hours, despite accounting for fewer viewing sessions than Movies.

Movies record 382,330 sessions compared with 267,670 for TV Shows.

Average completion percentages are similar at 65.4% for Movies and 65.2% for TV Shows, indicating that the major difference is total viewing duration rather than average completion percentage.

---

## Q5: Watch Hours by Language

### SQL Query

```sql
SELECT
    t.language,
    ROUND(
        SUM(w.watch_duration_min) / 60.0, 1
    ) AS watch_hours,
    COUNT(*) AS plays
FROM watch_history w
JOIN titles t
    ON t.title_id = w.title_id
GROUP BY t.language
ORDER BY watch_hours DESC;
```

### Business Observation

English-language content generates the highest engagement on StreamFlix, accounting for approximately 1.35 million watch hours and 40.58% of total viewing time.

Hindi and Spanish rank second and third, with 464,337.8 and 347,738.2 watch hours respectively.

These results suggest that English remains the leading content language, while Hindi and Spanish are also important categories for content acquisition and localization strategies.

---

## Q6: Completion Rate by Genre

### SQL Query

```sql
SELECT
    t.primary_genre,
    ROUND(AVG(w.completion_pct), 1)
        AS avg_completion_pct,
    SUM(
        CASE
            WHEN w.completed = 'True' THEN 1
            ELSE 0
        END
    ) AS completed_sessions,
    COUNT(*) AS total_sessions
FROM watch_history w
JOIN titles t
    ON t.title_id = w.title_id
GROUP BY t.primary_genre
ORDER BY avg_completion_pct DESC;
```

### Business Observation

Musical content achieved the highest average completion percentage at 66.8%, followed by Animation at 66.4% and Stand-Up at 66.3%.

Completion percentages vary relatively little across genres, ranging from 64.7% to 66.8%.

This suggests broadly similar viewing-completion behavior across content categories.

---

## Q7: Subscriber Engagement by Plan

### SQL Query

```sql
SELECT
    s.plan_type,
    COUNT(DISTINCT s.subscriber_id)
        AS subscribers,
    ROUND(
        SUM(w.watch_duration_min) / 60.0
        / COUNT(DISTINCT s.subscriber_id),
        1
    ) AS avg_hours_per_subscriber
FROM watch_history w
JOIN subscribers s
    ON s.subscriber_id = w.subscriber_id
GROUP BY s.plan_type
ORDER BY avg_hours_per_subscriber DESC;
```

### Business Observation

Premium subscribers show the highest average viewing engagement at 228.8 hours per subscriber, followed closely by Basic with Ads at 226.9 hours.

Standard subscribers average 214.2 hours but represent the largest viewing subscriber segment.

These findings suggest that subscription plans differ moderately in viewing engagement, although the results do not establish that plan type causes these differences.

---

## Q8: Device Usage Share

### SQL Query

```sql
SELECT
    w.device,
    COUNT(*) AS sessions,
    ROUND(
        100.0 * COUNT(*) /
        (SELECT COUNT(*) FROM watch_history),
        1
    ) AS pct_of_sessions
FROM watch_history w
GROUP BY w.device
ORDER BY sessions DESC;
```

### Business Observation

Smart TV is the most frequently used viewing device on StreamFlix, accounting for 34.1% of all viewing sessions, followed by Mobile at 27.0%.

Together, these devices represent approximately 61.1% of viewing activity.

This suggests that optimizing playback performance, navigation, and user experience on Smart TVs and mobile devices should be a priority.

---

## Q9: Active and Inactive Subscriber Rates

### SQL Query

```sql
SELECT
    COUNT(*) AS total_subscribers,
    SUM(
        CASE WHEN is_active = 'True'
        THEN 1 ELSE 0 END
    ) AS active_subscribers,
    SUM(
        CASE WHEN is_active = 'False'
        THEN 1 ELSE 0 END
    ) AS inactive_subscribers,
    ROUND(
        100.0 * SUM(
            CASE WHEN is_active = 'True'
            THEN 1 ELSE 0 END
        ) / COUNT(*),
        2
    ) AS active_rate_pct,
    ROUND(
        100.0 * SUM(
            CASE WHEN is_active = 'False'
            THEN 1 ELSE 0 END
        ) / COUNT(*),
        2
    ) AS inactive_rate_pct
FROM subscribers;
```

### Business Observation

StreamFlix has 15,000 subscribers, of whom 11,199 (74.66%) are active and 3,801 (25.34%) are inactive.

This inactive subscriber share highlights an opportunity to investigate customer disengagement and improve retention.

However, it represents the current inactive proportion rather than a monthly churn rate.

---

## Q10: Monthly Recurring Revenue and ARPU

### SQL Query

```sql
SELECT
    ROUND(SUM(monthly_price_usd), 2)
        AS mrr_usd,
    COUNT(*)
        AS active_subscribers,
    ROUND(
        SUM(monthly_price_usd) / COUNT(*), 2
    ) AS arpu_usd
FROM subscribers
WHERE is_active = 'True';
```

### Business Observation

StreamFlix generates $175,868.51 in estimated Monthly Recurring Revenue (MRR) from 11,199 active subscribers, with an average monthly revenue per active subscriber (ARPU) of $15.70.

These metrics provide a baseline for evaluating subscription revenue performance and opportunities for revenue growth.

---

## Q11: Watchlist Conversion Rate

### SQL Query

```sql
SELECT
    COUNT(*) AS watchlist_entries,
    SUM(
        CASE
            WHEN watched = 'True' THEN 1
            ELSE 0
        END
    ) AS converted,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN watched = 'True' THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS conversion_rate_pct
FROM watchlist;
```

### Business Observation

StreamFlix has 65,000 watchlist entries, of which 30,048 (46.23%) are marked as watched.

The remaining 53.77% have not been marked as watched, indicating an opportunity to explore recommendation improvements and watchlist reminders to encourage users to engage with saved content.

---

## Q12: Content Investment Efficiency by Genre

### SQL Query

```sql
SELECT
    t.primary_genre,
    ROUND(
        SUM(t.license_cost_usd) / 1000.0, 0
    ) AS spend_thousands_usd,
    ROUND(
        SUM(t.total_watch_hours), 0
    ) AS watch_hours,
    ROUND(
        SUM(t.total_watch_hours)
        / (SUM(t.license_cost_usd) / 1000.0),
        3
    ) AS hours_per_1k_usd
FROM titles t
GROUP BY t.primary_genre
ORDER BY hours_per_1k_usd DESC;
```

### Business Observation

Animation demonstrates the highest content investment efficiency, generating 0.207 watch hours per $1,000 of recorded licensing expenditure.

Kids & Family and Documentary rank second and third, while Horror has the lowest ratio at 0.130.

StreamFlix should consider these engagement-efficiency differences when reviewing content acquisition decisions, alongside subscriber demand, revenue contribution, content quality, and strategic value.

---

## Final SQL Analysis Summary

All 12 analytical SQL queries were successfully executed against the StreamFlix MySQL database.

### Major Business Findings

1. **Content Engagement:** Drama generates the highest watch hours among all genres.

2. **Content-Origin Markets:** The United States leads in total watch hours, while Australia leads in average viewing hours per watched title.

3. **Release Year Performance:** Titles released in 2026 collectively generate the most watch hours.

4. **Content Type:** TV Shows account for approximately 86.47% of total viewing hours.

5. **Language Performance:** English is the leading content language.

6. **Completion Behavior:** Musical has the highest average completion percentage.

7. **Subscriber Engagement:** Premium subscribers have the highest average watch hours among viewing subscribers.

8. **Device Usage:** Smart TVs and mobile devices account for most viewing sessions.

9. **Subscriber Activity:** 74.66% of subscribers are currently active.

10. **Revenue:** Estimated monthly recurring revenue is $175,868.51, with monthly ARPU of $15.70.

11. **Watchlist Conversion:** 46.23% of saved watchlist entries are marked as watched.

12. **Content Investment:** Animation demonstrates the highest watch-hours-to-licensing-cost efficiency.

### Conclusion

The StreamFlix SQL analysis provides insights into content consumption, subscriber engagement, revenue performance, device preferences, and licensing-cost efficiency.

These findings will support the development of the Power BI dashboard and the final management report.

---

**Prepared by:** Raghavendra  
**Project:** StreamFlix Content Analytics  
**SQL Queries Completed:** 12/12
