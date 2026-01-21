-- revenue impact analysis

-- revenue per user
SELECT
    churn_status,
    ROUND(AVG(monthly_fee), 2) AS avg_monthly_revenue
FROM customers_base
GROUP BY churn_status;

-- total revenue by churn status
SELECT
    churn_status,
    ROUND(SUM(monthly_fee), 2) AS total_monthly_revenue
FROM customers_base
GROUP BY churn_status;

-- revenue lost due to chrun
SELECT
    ROUND(SUM(monthly_fee), 2) AS churned_revenue_loss
FROM customers_base
WHERE churn_status = 'Churned';

-- revenue at risk
SELECT
    ROUND(SUM(monthly_fee), 2) AS revenue_at_risk
FROM customers_base
WHERE churn_status = 'At Risk';

-- high value churned customers
SELECT
    customer_id,
    subscription_plan,
    monthly_fee,
    risk_score,
    days_since_last_login,
    engagement_bucket
FROM customers_base
WHERE churn_status = 'Churned'
ORDER BY monthly_fee DESC
LIMIT 20;

-- average revenue per user(arpu)
SELECT
    subscription_plan,
    churn_status,
    ROUND(SUM(monthly_fee), 2) AS total_revenue
FROM customers_base
GROUP BY subscription_plan, churn_status
ORDER BY subscription_plan, churn_status;

-- monthly revenue trend
SELECT
    signup_month,
    ROUND(SUM(monthly_fee), 2) AS total_revenue
FROM customers_base
GROUP BY signup_month
ORDER BY signup_month;


