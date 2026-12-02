CREATE SCHEMA ChurnAnalysis;

USE ChurnAnalysis;

SELECT * FROM ecomchurn;

## Q1. How many total customers are present in the dataset?
SELECT COUNT(*) AS total_customers
FROM ecomchurn;

## Q2. How many customers are active and how many have churned?
SELECT CustomerStatus, COUNT(*) AS TotalCustomers
FROM ecomchurn
GROUP BY CustomerStatus;

## Q3. What is the overall customer churn rate?
SELECT ROUND(AVG(Churn) * 100, 2) AS ChurnRate
FROM ecomchurn;

## Q4. Display the first 10 churned customers.
SELECT CustomerID, Tenure, Gender, SatisfactionScore, Churn
FROM ecomchurn
WHERE Churn = 1
ORDER BY CustomerID
LIMIT 10;

## Q5. Does customer tenure affect churn?
SELECT Churn, COUNT(*) AS Total_Customers, ROUND(AVG(Tenure), 2) AS Average_Tenure
FROM ecomchurn
GROUP BY Churn;

## Q6. Which city tier has the highest customer churn rate?
SELECT CityTier, COUNT(*) AS TotalCustomer, SUM(Churn) AS ChurnedCustomers,
ROUND(AVG(Churn) * 100,2) AS ChurnRate
FROM ecomchurn
GROUP BY CityTier
ORDER BY ChurnRate DESC;

## Q7. Which payment method has the highest customer churn?
SELECT PreferredPaymentMode, COUNT(*) AS TotalCustomers, SUM(Churn) AS churnedCustomer,
ROUND(AVG(Churn) *100, 2) AS ChurnRate
FROM ecomchurn
GROUP BY PreferredPaymentMode
ORDER BY ChurnRate DESC;

## Q8 .Satisfaction vs Churn
SELECT SatisfactionScore, COUNT(*) AS TotalCustomer, SUM(Churn) AS ChurnedCustomers,
ROUND(AVG(Churn) * 100, 2) AS ChurnRate
FROM ecomchurn
GROUP BY SatisfactionScore
ORDER BY SatisfactionScore;


## Q9. Which gender group has the highest churn rate?
SELECT Gender, COUNT(*) AS Total_Customers, SUM(Churn) AS Churned_Customers,
ROUND(AVG(Churn) * 100, 2) AS Churn_Rate
FROM ecomchurn
GROUP BY Gender
ORDER BY Churn_Rate DESC;

## Q10 Top 3 categories which have most churned customers?
SELECT PreferedOrderCat, COUNT(*) AS ChurnedCustomers
FROM ecomchurn
WHERE Churn = 1
GROUP BY PreferedOrderCat
ORDER BY ChurnedCustomers DESC
LIMIT 3;

## Q11. Are customers who complain more likely to churn?
SELECT Complain, COUNT(*) AS TotalCutsomers, SUM(Churn) AS ChurnedCustomers,
ROUND(AVG(Churn) *100 ,2) AS ChurnRate
FROM ecomchurn
GROUP BY Complain;

## Q12. Which customers have not ordered for more than 30 days?
SELECT CustomerID, DaySinceLastOrder, OrderCount, Churn
FROM ecomchurn
WHERE DaySinceLastOrder > 30
ORDER BY DaySinceLastOrder DESC;

## Q13. Find customers whose cashback amount is above the average cashback amount.
SELECT CustomerID, CashbackAmount, Churn
FROM ecomchurn
WHERE CashbackAmount > (
    SELECT AVG(CashbackAmount)
    FROM ecomchurn
);