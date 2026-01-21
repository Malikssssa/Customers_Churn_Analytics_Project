-- behavioral churn analysis

-- time to churn (tenure of churn users)
SELECT
    churn_status,
    ROUND(AVG(tenure_months), 2) AS avg_tenure_months,
    MIN(tenure_months) AS min_tenure,
    MAX(tenure_months) AS max_tenure
FROM customers_base
GROUP BY churn_status;

-- engagement comparison by churn status
SELECT
    churn_status,
    ROUND(AVG(engagement_rate), 2) AS avg_engagement,
    ROUND(AVG(daily_watch_time_hours), 2) AS avg_watch_time
FROM customers_base
GROUP BY churn_status;

-- support behaviour before churn
SELECT
    churn_status,
    ROUND(AVG(support_queries), 2) AS avg_support_queries
FROM customers_base
GROUP BY churn_status;

-- inactivity behaviour before churn
SELECT
    churn_status,
    ROUND(AVG(days_since_last_login), 2) AS avg_days_inactive
FROM customers_base
GROUP BY churn_status;

-- behavior bucket vs churn

-- engagement bucket
SELECT
    engagement_bucket,
    churn_status,
    COUNT(*) AS users
FROM customers_base
GROUP BY engagement_bucket, churn_status
ORDER BY engagement_bucket, churn_status;

-- usage bucket
SELECT
    usage_bucket,
    churn_status,
    COUNT(*) AS users
FROM customers_base
GROUP BY usage_bucket, churn_status
ORDER BY usage_bucket, churn_status;

-- support bucket
SELECT
    support_bucket,
    churn_status,
    COUNT(*) AS users
FROM customers_base
GROUP BY support_bucket, churn_status
ORDER BY support_bucket, churn_status;

-- early warning signals
SELECT
    churn_status,
    ROUND(AVG(days_since_last_login), 2) AS avg_inactivity_days,
    ROUND(AVG(engagement_rate), 2) AS avg_engagement,
    ROUND(AVG(daily_watch_time_hours), 2) AS avg_watch_time,
    ROUND(AVG(support_queries), 2) AS avg_support_queries,
    ROUND(AVG(customer_satisfaction_score), 2) AS avg_satisfaction
FROM customers_base
GROUP BY churn_status;


