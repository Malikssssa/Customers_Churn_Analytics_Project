-- final kpi layer

-- master kpi view
CREATE OR REPLACE VIEW master_kpi_view AS
SELECT
    signup_month,
    COUNT(*) AS total_users,
    SUM(CASE WHEN churn_status = 'Active' THEN 1 ELSE 0 END) AS active_users,
    SUM(CASE WHEN churn_status = 'At Risk' THEN 1 ELSE 0 END) AS at_risk_users,
    SUM(CASE WHEN churn_status = 'Churned' THEN 1 ELSE 0 END) AS churned_users,

    ROUND(
        SUM(CASE WHEN churn_status = 'Churned' THEN 1 ELSE 0 END) / COUNT(*),
        3
    ) AS churn_rate,

    ROUND(AVG(monthly_fee), 2) AS arpu,

    ROUND(
        SUM(CASE WHEN churn_status = 'Churned' THEN monthly_fee ELSE 0 END),
        2
    ) AS revenue_lost,

    ROUND(
        SUM(CASE WHEN churn_status = 'At Risk' THEN monthly_fee ELSE 0 END),
        2
    ) AS revenue_at_risk

FROM customers_base
GROUP BY signup_month;

-- rolling churn rate
CREATE OR REPLACE VIEW rolling_churn_view AS
WITH monthly_summary AS (
    SELECT
        signup_month,
        COUNT(*) AS total_users,
        SUM(CASE WHEN churn_status = 'Churned' THEN 1 ELSE 0 END) AS churned_users
    FROM customers_base
    GROUP BY signup_month
)
SELECT
    signup_month,
    ROUND(churned_users / total_users, 3) AS churn_rate,

    ROUND(
        AVG(churned_users / total_users)
        OVER (ORDER BY signup_month ROWS BETWEEN 2 PRECEDING AND CURRENT ROW),
        3
    ) AS rolling_3_month_churn
FROM monthly_summary;

-- rank high risk customers
CREATE OR REPLACE VIEW high_risk_ranked_view AS
SELECT
    customer_id,
    churn_status,
    risk_score,
    monthly_fee,
    days_since_last_login,
    engagement_bucket,
    usage_bucket,
    RANK() OVER (ORDER BY risk_score DESC, monthly_fee DESC) AS risk_rank
FROM customers_base;

-- metric consistency checksum table

-- churn count consistency (must match both)
SELECT
    SUM(churned_users) AS churned_from_view
FROM churn_kpi_summary;

SELECT COUNT(*) 
FROM customers_base
WHERE churn_status = 'Churned';

-- revenue consistency
SELECT SUM(monthly_fee)
FROM customers_base;

SELECT SUM(total_revenue)
FROM revenue_impact_view;

-- cohort retnetion sanity
SELECT *
FROM cohort_retention_final
WHERE retention_rate > 1;

SELECT * FROM master_kpi_view;

SELECT * FROM rolling_churn_view;

SELECT * FROM cohort_retention_final;

SELECT * FROM high_risk_ranked_view;

SELECT * FROM high_risk_segments_view;

SELECT * FROM revenue_impact_view;

SELECT * FROM behavioral_signals_view;




