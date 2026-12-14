
CREATE DATABASE IF NOT EXISTS streamflix_content_analytics;

USE streamflix_content_analytics;


USE streamflix_content_analytics;

-- 1. SUBSCRIBERS
CREATE TABLE IF NOT EXISTS subscribers (
    subscriber_id VARCHAR(12) PRIMARY KEY,
    signup_date DATE,
    country VARCHAR(40),
    region VARCHAR(40),
    age INT,
    gender VARCHAR(20),
    plan_type VARCHAR(30),
    monthly_price_usd DECIMAL(6,2),
    household_size INT,
    primary_device VARCHAR(30),
    payment_method VARCHAR(30),
    tenure_months INT,
    is_active VARCHAR(5),
    churn_date VARCHAR(10)
);

-- 2. TITLES
CREATE TABLE IF NOT EXISTS titles (
    title_id VARCHAR(12) PRIMARY KEY,
    title_name VARCHAR(200),
    type VARCHAR(10),
    primary_genre VARCHAR(40),
    country VARCHAR(40),
    language VARCHAR(40),
    release_year INT,
    date_added DATE,
    maturity_rating VARCHAR(10),
    seasons INT,
    content_duration_min INT,
    is_original VARCHAR(5),
    license_type VARCHAR(30),
    director VARCHAR(80),
    `cast` VARCHAR(300),
    quality_score DECIMAL(5,2),
    popularity_score DECIMAL(5,4),
    license_cost_usd DECIMAL(14,2),
    license_expiry VARCHAR(10),
    total_watch_hours DECIMAL(14,2),
    total_plays INT
);

-- 3. WATCH HISTORY
CREATE TABLE IF NOT EXISTS watch_history (
    watch_id BIGINT PRIMARY KEY,
    subscriber_id VARCHAR(12),
    title_id VARCHAR(12),
    watch_date DATE,
    device VARCHAR(30),
    region VARCHAR(40),
    content_duration_min INT,
    watch_duration_min DECIMAL(10,2),
    completion_pct DECIMAL(5,2),
    completed VARCHAR(5),

    FOREIGN KEY (subscriber_id)
        REFERENCES subscribers(subscriber_id),
    FOREIGN KEY (title_id)
        REFERENCES titles(title_id)
);

-- 4. RATINGS
CREATE TABLE IF NOT EXISTS ratings (
    rating_id BIGINT PRIMARY KEY,
    subscriber_id VARCHAR(12),
    title_id VARCHAR(12),
    rating INT,
    rating_date DATE,

    FOREIGN KEY (subscriber_id)
        REFERENCES subscribers(subscriber_id),
    FOREIGN KEY (title_id)
        REFERENCES titles(title_id)
);

-- 5. REVIEWS
CREATE TABLE IF NOT EXISTS reviews (
    review_id BIGINT PRIMARY KEY,
    subscriber_id VARCHAR(12),
    title_id VARCHAR(12),
    review_text VARCHAR(500),
    sentiment VARCHAR(10),
    helpful_votes INT,
    review_date DATE,

    FOREIGN KEY (subscriber_id)
        REFERENCES subscribers(subscriber_id),
    FOREIGN KEY (title_id)
        REFERENCES titles(title_id)
);

-- 6. WATCHLIST
CREATE TABLE IF NOT EXISTS watchlist (
    watchlist_id BIGINT PRIMARY KEY,
    subscriber_id VARCHAR(12),
    title_id VARCHAR(12),
    added_date DATE,
    watched VARCHAR(5),

    FOREIGN KEY (subscriber_id)
        REFERENCES subscribers(subscriber_id),
    FOREIGN KEY (title_id)
        REFERENCES titles(title_id)
);

-- VERIFY TABLE CREATION
SHOW TABLES;

-- Import 650,000 watch history records
LOAD DATA LOCAL INFILE
'D:/internship/StreamFlix Content Analytics/data/processed/watch_history_clean.csv'
INTO TABLE watch_history
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    watch_id,
    subscriber_id,
    title_id,
    watch_date,
    device,
    region,
    content_duration_min,
    watch_duration_min,
    completion_pct,
    @completed
)
SET completed = TRIM(BOTH '\r' FROM @completed);


LOAD DATA LOCAL INFILE
'D:/internship/StreamFlix Content Analytics/data/processed/ratings_clean.csv'
INTO TABLE ratings
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    rating_id,
    subscriber_id,
    title_id,
    rating,
    @rating_date
)
SET rating_date = STR_TO_DATE(
    TRIM(BOTH '\r' FROM @rating_date),
    '%Y-%m-%d'
);

-- Verify
SELECT COUNT(*) AS Total_Ratings
FROM ratings;


USE streamflix_content_analytics;

LOAD DATA LOCAL INFILE
'D:/internship/StreamFlix Content Analytics/data/processed/reviews_clean.csv'
INTO TABLE reviews
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    review_id,
    subscriber_id,
    title_id,
    review_text,
    sentiment,
    helpful_votes,
    @review_date
)
SET review_date = STR_TO_DATE(
    TRIM(BOTH '\r' FROM @review_date),
    '%Y-%m-%d'
);

-- Verify total imported reviews
SELECT COUNT(*) AS Total_Reviews
FROM reviews;

    
USE streamflix_content_analytics;

LOAD DATA LOCAL INFILE
'D:/internship/StreamFlix Content Analytics/data/processed/watchlist_clean.csv'
INTO TABLE watchlist
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    watchlist_id,
    subscriber_id,
    title_id,
    @added_date,
    @watched
)
SET
    added_date = STR_TO_DATE(@added_date, '%Y-%m-%d'),
    watched = TRIM(BOTH '\r' FROM @watched);

SELECT COUNT(*) AS Total_Watchlist
FROM watchlist;

SELECT
    (SELECT COUNT(*) FROM subscribers) AS Subscribers,
    (SELECT COUNT(*) FROM titles) AS Titles,
    (SELECT COUNT(*) FROM watch_history) AS Watch_History,
    (SELECT COUNT(*) FROM ratings) AS Ratings,
    (SELECT COUNT(*) FROM reviews) AS Reviews,
    (SELECT COUNT(*) FROM watchlist) AS Watchlist;
    

SELECT
    COUNT(*) AS Total_Sessions,
    ROUND(SUM(watch_duration_min) / 60, 2)
        AS Total_Watch_Hours,
    ROUND(AVG(completion_pct), 2)
        AS Avg_Completion_Rate
FROM watch_history;


-- Q1: Top genres by total watch hours
SELECT
    t.primary_genre,
    ROUND(SUM(w.watch_duration_min) / 60.0, 1) AS watch_hours,
    COUNT(*) AS plays
FROM watch_history w
JOIN titles t
    ON t.title_id = w.title_id
GROUP BY t.primary_genre
ORDER BY watch_hours DESC;


-- Q2: Content-origin countries and watch-hours efficiency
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

-- Q3: Engagement by Release Year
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

-- Q4: Movies vs TV Shows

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

-- Q5: Watch Hours by Language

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

-- Q6: Completion Rate by Genre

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

-- Q7: Subscriber Engagement by Plan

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

-- Q8: Device Usage Share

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

-- Q9: Active and Inactive Subscriber Rates

SELECT
    COUNT(*) AS total_subscribers,

    SUM(CASE WHEN is_active = 'True'
        THEN 1 ELSE 0 END) AS active_subscribers,

    SUM(CASE WHEN is_active = 'False'
        THEN 1 ELSE 0 END) AS inactive_subscribers,

    ROUND(
        100.0 * SUM(CASE WHEN is_active = 'True'
            THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS active_rate_pct,

    ROUND(
        100.0 * SUM(CASE WHEN is_active = 'False'
            THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS inactive_rate_pct

FROM subscribers;

-- Q10: Monthly Recurring Revenue and ARPU

SELECT
    ROUND(SUM(monthly_price_usd), 2) AS mrr_usd,

    COUNT(*) AS active_subscribers,

    ROUND(
        SUM(monthly_price_usd) / COUNT(*), 2
    ) AS arpu_usd

FROM subscribers

WHERE is_active = 'True';

-- Q11: Watchlist Conversion Rate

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

-- Q12: Content Investment Efficiency by Genre

SELECT
    t.primary_genre,

    ROUND(
        SUM(t.license_cost_usd) / 1000.0, 0
    ) AS spend_thousands_usd,

    ROUND(
        SUM(t.total_watch_hours), 0
    ) AS watch_hours,

    ROUND(
        SUM(t.total_watch_hours) /
        (SUM(t.license_cost_usd) / 1000.0), 3
    ) AS hours_per_1k_usd

FROM titles t

GROUP BY t.primary_genre

ORDER BY hours_per_1k_usd DESC;
