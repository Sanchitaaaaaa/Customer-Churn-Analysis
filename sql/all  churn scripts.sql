
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS churn_rate
FROM customer_churn.raw_customer_churn;


SELECT
    Contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        AVG(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0.0 END)
        * 100, 2
    ) AS churn_rate
FROM customer_churn.raw_customer_churn
GROUP BY Contract
ORDER BY churn_rate DESC;


SELECT
    InternetService,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers
FROM customer_churn.raw_customer_churn
GROUP BY InternetService
ORDER BY churned_customers DESC;


SELECT
    PaymentMethod,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        AVG(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0.0 END) * 100,
        2
    ) AS churn_rate
FROM customer_churn.raw_customer_churn
GROUP BY PaymentMethod
ORDER BY churn_rate DESC;

SELECT
    Churn,
    COUNT(*) AS total_customers,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charges
FROM customer_churn.raw_customer_churn
GROUP BY Churn;


SELECT
    gender,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        AVG(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0.0 END) * 100,
        2
    ) AS churn_rate
FROM customer_churn.raw_customer_churn
GROUP BY gender;


SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        WHEN tenure <= 48 THEN '25-48 Months'
        ELSE '49-72 Months'
    END AS tenure_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        AVG(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0.0 END) * 100,
        2
    ) AS churn_rate
FROM customer_churn.raw_customer_churn
GROUP BY tenure_group
ORDER BY MIN(tenure);

SELECT
    SeniorCitizen,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        AVG(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0.0 END) * 100,
        2
    ) AS churn_rate
FROM customer_churn.raw_customer_churn
GROUP BY SeniorCitizen;


SELECT
    OnlineSecurity,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        AVG(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0.0 END) * 100,
        2
    ) AS churn_rate
FROM customer_churn.raw_customer_churn
GROUP BY OnlineSecurity;


SELECT
    TechSupport,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        AVG(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0.0 END) * 100,
        2
    ) AS churn_rate
FROM customer_churn.raw_customer_churn
GROUP BY TechSupport;


SELECT
    PaperlessBilling,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        AVG(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0.0 END) * 100,
        2
    ) AS churn_rate
FROM customer_churn.raw_customer_churn
GROUP BY PaperlessBilling;


SELECT
    MultipleLines,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        AVG(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0.0 END) * 100,
        2
    ) AS churn_rate
FROM customer_churn.raw_customer_churn
GROUP BY MultipleLines;


SELECT
    Dependents,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        AVG(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0.0 END) * 100,
        2
    ) AS churn_rate
FROM customer_churn.raw_customer_churn
GROUP BY Dependents;

SELECT
    Partner,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        AVG(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0.0 END) * 100,
        2
    ) AS churn_rate
FROM customer_churn.raw_customer_churn
GROUP BY Partner;


SELECT
    CASE
        WHEN MonthlyCharges < 35 THEN 'Low Charges'
        WHEN MonthlyCharges < 70 THEN 'Medium Charges'
        ELSE 'High Charges'
    END AS charge_category,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        AVG(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0.0 END) * 100,
        2
    ) AS churn_rate
FROM customer_churn.raw_customer_churn
GROUP BY charge_category
ORDER BY MIN(MonthlyCharges);


WITH Contract_Analysis AS (
    SELECT
        Contract,
        COUNT(*) AS total_customers,
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
            AS churned_customers,
        ROUND(
            AVG(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0.0 END) * 100,
            2
        ) AS churn_rate
    FROM customer_churn.raw_customer_churn
    GROUP BY Contract
)

SELECT *
FROM Contract_Analysis
ORDER BY churn_rate DESC;


SELECT
    customerID,
    tenure,
    MonthlyCharges,
    Contract,
    Churn
FROM customer_churn.raw_customer_churn
WHERE MonthlyCharges > (
    SELECT AVG(MonthlyCharges)
    FROM customer_churn.raw_customer_churn
)
ORDER BY MonthlyCharges DESC;

SELECT
    Churn,
    COUNT(*) AS total_customers,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charges
FROM customer_churn.raw_customer_churn
WHERE MonthlyCharges > (
    SELECT AVG(MonthlyCharges)
    FROM customer_churn.raw_customer_churn
)
GROUP BY Churn;

SELECT
    customerID,
    tenure,
    MonthlyCharges,
    Churn,
    RANK() OVER (
        ORDER BY tenure DESC
    ) AS tenure_rank,
    ROW_NUMBER() OVER (
        ORDER BY tenure DESC
    ) AS row_num
FROM customer_churn.raw_customer_churn
LIMIT 20;

SELECT
    customerID,
    tenure,
    MonthlyCharges,
    Contract,
    Churn,
    CASE
        WHEN tenure <= 12 AND Churn = 'Yes'
            THEN 'High Risk'
        WHEN tenure <= 24 AND Churn = 'Yes'
            THEN 'Medium Risk'
        WHEN Churn = 'Yes'
            THEN 'Low Risk'
        ELSE 'No Current Churn'
    END AS customer_risk
FROM customer_churn.raw_customer_churn
ORDER BY tenure ASC;


SELECT
    CASE
        WHEN tenure <= 12 AND Churn = 'Yes'
            THEN 'High Risk'
        WHEN tenure <= 24 AND Churn = 'Yes'
            THEN 'Medium Risk'
        WHEN Churn = 'Yes'
            THEN 'Low Risk'
        ELSE 'No Current Churn'
    END AS customer_risk,
    COUNT(*) AS total_customers
FROM customer_churn.raw_customer_churn
GROUP BY customer_risk;


WITH Customer_Segments AS (
    SELECT
        customerID,
        Contract,
        MonthlyCharges,
        tenure,
        Churn,
        CASE
            WHEN tenure <= 12 THEN 'New Customer'
            WHEN tenure <= 48 THEN 'Mid-Term Customer'
            ELSE 'Long-Term Customer'
        END AS tenure_segment
    FROM customer_churn.raw_customer_churn
),

Segment_Analysis AS (
    SELECT
        tenure_segment,
        COUNT(*) AS total_customers,
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
            AS churned_customers,
        ROUND(
            AVG(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0.0 END) * 100,
            2
        ) AS churn_rate,
        ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charges
    FROM Customer_Segments
    GROUP BY tenure_segment
)

SELECT *
FROM Segment_Analysis
ORDER BY churn_rate DESC;












