-- Base Table

CREATE TABLE customers_base AS
SELECT
    *,
    
    -- Time-based features
    DATEDIFF(CURDATE(), signup_date) AS days_since_signup,
    DATEDIFF(CURDATE(), last_login_date) AS days_since_last_login,
    FLOOR(DATEDIFF(CURDATE(), signup_date) / 30) AS tenure_months,

    -- Age bucket
    CASE
        WHEN age < 25 THEN '18-24'
        WHEN age BETWEEN 25 AND 34 THEN '25-34'
        WHEN age BETWEEN 35 AND 44 THEN '35-44'
        WHEN age BETWEEN 45 AND 54 THEN '45-54'
        ELSE '55+'
    END AS age_group,

    -- Engagement bucket
    CASE
        WHEN engagement_rate >= 8 THEN 'High'
        WHEN engagement_rate BETWEEN 4 AND 7 THEN 'Medium'
        ELSE 'Low'
    END AS engagement_bucket,

    -- Usage bucket
    CASE
        WHEN daily_watch_time_hours >= 3 THEN 'High'
        WHEN daily_watch_time_hours BETWEEN 1 AND 3 THEN 'Medium'
        ELSE 'Low'
    END AS usage_bucket,
    
    -- Support intensity
    CASE
        WHEN support_queries = 0 THEN 'None'
        WHEN support_queries BETWEEN 1 AND 3 THEN 'Low'
        WHEN support_queries BETWEEN 4 AND 6 THEN 'Medium'
        ELSE 'High'
    END AS support_bucket

FROM customers_raw;

SELECT COUNT(*) FROM customers_base;







