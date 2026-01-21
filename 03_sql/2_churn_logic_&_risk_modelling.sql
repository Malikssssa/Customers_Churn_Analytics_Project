-- chrun logic and risk modelling


-- disabling safe mode
SET SQL_SAFE_UPDATES = 0;



-- churn and risk coulmns added 
ALTER TABLE customers_base
ADD COLUMN churn_status VARCHAR(20),
ADD COLUMN risk_score INT;


-- risk score populte
UPDATE customers_base
SET risk_score =
    (
        -- Recency risk
        CASE
            WHEN days_since_last_login > 60 THEN 3
            WHEN days_since_last_login BETWEEN 31 AND 60 THEN 2
            WHEN days_since_last_login BETWEEN 15 AND 30 THEN 1
            ELSE 0
        END

        +

        -- Engagement risk
        CASE
            WHEN engagement_bucket = 'Low' THEN 2
            WHEN engagement_bucket = 'Medium' THEN 1
            ELSE 0
        END

        +

        -- Usage risk
        CASE
            WHEN usage_bucket = 'Low' THEN 2
            WHEN usage_bucket = 'Medium' THEN 1
            ELSE 0
        END

        +

        -- Support friction risk
        CASE
            WHEN support_bucket = 'High' THEN 2
            WHEN support_bucket = 'Medium' THEN 1
            ELSE 0
        END

        +

        -- Payment behavior risk
        CASE
            WHEN payment_history = 'Missed' THEN 3
            WHEN payment_history = 'Delayed' THEN 1
            ELSE 0
        END

        +

        -- Satisfaction risk
        CASE
            WHEN customer_satisfaction_score <= 3 THEN 2
            WHEN customer_satisfaction_score BETWEEN 4 AND 6 THEN 1
            ELSE 0
        END
    );



-- churn status condtion
UPDATE customers_base
SET churn_status =
    CASE
        WHEN risk_score >= 8 THEN 'Churned'
        WHEN risk_score BETWEEN 4 AND 7 THEN 'At Risk'
        ELSE 'Active'
    END;


-- sanity check distibution
SELECT churn_status, COUNT(*) AS users
FROM customers_base
GROUP BY churn_status;


-- inspecting high risk customers
SELECT
    customer_id,
    churn_status,
    risk_score,
    days_since_last_login,
    engagement_bucket,
    usage_bucket,
    support_bucket,
    payment_history,
    customer_satisfaction_score
FROM customers_base
ORDER BY risk_score DESC
LIMIT 50;