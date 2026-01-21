-- analysis view and bi layer

-- churn summary view (kpi layer)
CREATE OR REPLACE VIEW churn_kpi_summary AS
SELECT
    signup_month,
    COUNT(*) AS total_users,
    SUM(CASE WHEN churn_status = 'Churned' THEN 1 ELSE 0 END) AS churned_users,
    SUM(CASE WHEN churn_status = 'Active' THEN 1 ELSE 0 END) AS active_users,
    SUM(CASE WHEN churn_status = 'At Risk' THEN 1 ELSE 0 END) AS at_risk_users,
    ROUND(
        SUM(CASE WHEN churn_status = 'Churned' THEN 1 ELSE 0 END) / COUNT(*),
        3
    ) AS churn_rate
FROM customers_base
GROUP BY signup_month;

-- revenue impact view
CREATE OR REPLACE VIEW revenue_impact_view AS
SELECT
    signup_month,
    churn_status,
    COUNT(*) AS users,
    ROUND(SUM(monthly_fee), 2) AS total_revenue,
    ROUND(AVG(monthly_fee), 2) AS arpu
FROM customers_base
GROUP BY signup_month, churn_status;

-- high risk segments view
CREATE OR REPLACE VIEW high_risk_segments_view AS
SELECT
    region,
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
GROUP BY region, subscription_plan, engagement_bucket, usage_bucket;

-- behavioral signals view
CREATE OR REPLACE VIEW behavioral_signals_view AS
SELECT
    churn_status,
    ROUND(AVG(days_since_last_login), 2) AS avg_inactivity_days,
    ROUND(AVG(engagement_rate), 2) AS avg_engagement,
    ROUND(AVG(daily_watch_time_hours), 2) AS avg_watch_time,
    ROUND(AVG(support_queries), 2) AS avg_support_queries,
    ROUND(AVG(customer_satisfaction_score), 2) AS avg_satisfaction
FROM customers_base
GROUP BY churn_status;

-- cohort retention view
CREATE OR REPLACE VIEW cohort_retention_view AS
WITH cohort_data AS (
    SELECT
        cohort_month,
        cohort_index,
        COUNT(DISTINCT customer_id) AS active_users
    FROM customers_base
    GROUP BY cohort_month, cohort_index
),
cohort_sizes AS (
    SELECT
        cohort_month,
        COUNT(DISTINCT customer_id) AS cohort_size
    FROM customers_base
    WHERE cohort_index = 0
    GROUP BY cohort_month
)
SELECT
    cd.cohort_month,
    cd.cohort_index,
    cd.active_users,
    cs.cohort_size,
    ROUND(cd.active_users / cs.cohort_size, 3) AS retention_rate
FROM cohort_data cd
JOIN cohort_sizes cs
    ON cd.cohort_month = cs.cohort_month;

-- customer movement view 
CREATE OR REPLACE VIEW customer_movement_view AS
WITH monthly_counts AS (
    SELECT
        signup_month,
        COUNT(*) AS total_customers
    FROM customers_base
    GROUP BY signup_month
)
SELECT
    signup_month,
    total_customers,
    LAG(total_customers) OVER (ORDER BY signup_month) AS prev_month_customers,
    total_customers - LAG(total_customers) OVER (ORDER BY signup_month) AS net_change
FROM monthly_counts;


