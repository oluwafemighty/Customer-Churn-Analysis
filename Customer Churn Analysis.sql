SELECT COUNT(*) AS Total_Customer FROM customer_churn.customers;
SELECT * FROM customer_churn.customers;
SELECT
churn,
COUNT(*) AS Total,
ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer_churn.customers), 2) AS percent
FROM customer_churn.customers
GROUP BY churn;

SELECT
Contract,
COUNT(*) AS Total,
SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned,
ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100 / COUNT(*), 2) AS churn_rate
FROM customer_churn.customers
GROUP BY Contract
ORDER BY churn_rate DESC;

SELECT
InternetService,
COUNT(*) AS Total,
SUM(CASE WHEN Churn = 'YES' THEN 1 ELSE 0 END) AS churned,
ROUND(SUM(CASE WHEN Churn = 'YES' THEN 1 ELSE 0 END) * 100 / COUNT(*), 2) AS churn_rate
FROM customer_churn.customers
GROUP BY InternetService
ORDER BY churn_rate DESC;

SELECT
gender,
COUNT(*) AS Total,
SUM(CASE WHEN Churn = 'YES' THEN 1 ELSE 0 END) AS churned,
ROUND(SUM(CASE WHEN Churn = 'YES' THEN 1 ELSE 0 END) * 100 / COUNT(*), 2) AS churn_rate
FROM customer_churn.customers
GROUP BY gender
ORDER BY churn_rate DESC;

SELECT
PhoneService,
COUNT(*) AS Total,
SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned,
ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100 / COUNT(*), 2) AS churn_rate
FROM customer_churn.customers
GROUP BY PhoneService
ORDER BY churn_rate DESC;
SET SESSION sql_mode = '';

SELECT
gender,
Contract,
InternetService,
PaymentMethod,
COUNT(*) AS Total,
SUM(CASE WHEN Churn = 'YES' THEN 1 ELSE 0 END) AS churned,
ROUND(SUM(CASE WHEN Churn = 'YES' THEN 1 ELSE 0 END) * 100 / COUNT(*), 2) AS churn_rate
FROM customer_churn.customers
GROUP BY gender, Contract, InternetService, PaymentMethod
ORDER BY churn_rate DESC LIMIT 100;

SELECT 
CASE 
WHEN tenure <= 12 THEN 'New (0-12 Month)'
WHEN tenure BETWEEN 13 AND 36 THEN 'Mid (13-36 Month)'
ELSE 'Loyal (37+ Month)'
END AS tenure_group,
COUNT(*) AS Total,
SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned,
ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100 / COUNT(*), 2)  AS churn_rate
FROM customer_churn.customers
GROUP BY tenure_group
ORDER BY churn_rate DESC;