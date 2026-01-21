-- high risk segment identification

-- churn rate by subscription plan
SELECT
    subscription_plan,
    COUNT(*) AS total_users,
    SUM(CASE WHEN churn_status = 'Churned' THEN 1 ELSE 0 END) AS churned_users,
    ROUND(
        SUM(CASE WHEN churn_status = 'Churned' THEN 1 ELSE 0 END) / COUNT(*),
        3
    ) AS churn_rate
FROM customers_base
GROUP BY subscription_plan;

-- churn rate by region
SELECT
    region,
    COUNT(*) AS total_users,
    SUM(CASE WHEN churn_status = 'Churned' THEN 1 ELSE 0 END) AS churned_users,
    ROUND(
        SUM(CASE WHEN churn_status = 'Churned' THEN 1 ELSE 0 END) / COUNT(*),
        3
    ) AS churn_rate
FROM customers_base
GROUP BY region
ORDER BY churn_rate DESC;

-- churn rate by age group
SELECT
    age_group,
    COUNT(*) AS total_users,
    SUM(CASE WHEN churn_status = 'Churned' THEN 1 ELSE 0 END) AS churned_users,
    ROUND(
        SUM(CASE WHEN churn_status = 'Churned' THEN 1 ELSE 0 END) / COUNT(*),
        3
    ) AS churn_rate
FROM customers_base
GROUP BY age_group
ORDER BY churn_rate DESC;

-- churn rate by engagement level
SELECT
    engagement_bucket,
    COUNT(*) AS total_users,
    SUM(CASE WHEN churn_status = 'Churned' THEN 1 ELSE 0 END) AS churned_users,
    ROUND(
        SUM(CASE WHEN churn_status = 'Churned' THEN 1 ELSE 0 END) / COUNT(*),
        3
    ) AS churn_rate
FROM customers_base
GROUP BY engagement_bucket
ORDER BY churn_rate DESC;

-- churn rate by usage level
SELECT
    usage_bucket,
    COUNT(*) AS total_users,
    SUM(CASE WHEN churn_status = 'Churned' THEN 1 ELSE 0 END) AS churned_users,
    ROUND(
        SUM(CASE WHEN churn_status = 'Churned' THEN 1 ELSE 0 END) / COUNT(*),
        3
    ) AS churn_rate
FROM customers_base
GROUP BY usage_bucket
ORDER BY churn_rate DESC;

-- churn rate by support queries
SELECT
    support_bucket,
    COUNT(*) AS total_users,
    SUM(CASE WHEN churn_status = 'Churned' THEN 1 ELSE 0 END) AS churned_users,
    ROUND(
        SUM(CASE WHEN churn_status = 'Churned' THEN 1 ELSE 0 END) / COUNT(*),
        3
    ) AS churn_rate
FROM customers_base
GROUP BY support_bucket
ORDER BY churn_rate DESC;

-- worst case segments
SELECT
    subscription_plan,
    engagement_bucket,
    usage_bucket,
    COUNT(*) AS total_users,
    SUM(CASE WHEN churn_status = 'Churned' THEN 1 ELSE 0 END) AS churned_users,
    ROUND(
        SUM(CASE WHEN churn_status = 'Churned' THEN 1 ELSE 0 END) / COUNT(*),
        3
    ) AS churn_rate
FROM customers_base
GROUP BY subscription_plan, engagement_bucket, usage_bucket
HAVING COUNT(*) >= 20
ORDER BY churn_rate DESC;



