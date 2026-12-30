use ecomm;
-- DATA CLEANING 
-- check for missing/NULL values
SELECT
    COUNT(*) AS Total_Rows,
    SUM(Tenure IS NULL) AS Missing_Tenure,
    SUM(WarehouseToHome IS NULL) AS Missing_WarehouseToHome,
    SUM(HourSpendOnApp IS NULL) AS Missing_HourSpendOnApp,
    SUM(OrderAmountHikeFromlastYear IS NULL) AS Missing_OrderAmountHike,
    SUM(CouponUsed IS NULL) AS Missing_CouponUsed,
    SUM(OrderCount IS NULL) AS Missing_OrderCount,
    SUM(DaySinceLastOrder IS NULL) AS Missing_DaySinceLastOrder
FROM customer_churn;

-- calculate mean values for WarehouseToHome, HourSpendOnApp, OrderAmountHikeFromlastYear,DaySinceLastOrder
SELECT
    ROUND(AVG(WarehouseToHome)) AS Mean_WarehouseToHome,
    ROUND(AVG(HourSpendOnApp)) AS Mean_HourSpendOnApp,
    ROUND(AVG(OrderAmountHikeFromlastYear)) AS Mean_OrderAmountHike,
    ROUND(AVG(DaySinceLastOrder)) AS Mean_DaySinceLastOrder
FROM customer_churn;

-- calculate mode for Tenure
SELECT Tenure, COUNT(*) AS MODE
FROM customer_churn
WHERE Tenure IS NOT NULL
GROUP BY Tenure
ORDER BY MODE DESC
LIMIT 1;

-- calculate mode for CouponUsed
SELECT CouponUsed, COUNT(*) AS MODE
FROM customer_churn
WHERE CouponUsed IS NOT NULL
GROUP BY CouponUsed
ORDER BY MODE DESC
LIMIT 1;

-- calculate mode for ordercount
SELECT OrderCount, COUNT(*) AS MODE
FROM customer_churn
WHERE OrderCount IS NOT NULL
GROUP BY OrderCount
ORDER BY MODE DESC
LIMIT 1;

-- IMPUTE MISSING VALUES 
-- Fill missing values using mean 
UPDATE customer_churn
SET WarehouseToHome = 251
WHERE WarehouseToHome IS NULL;

UPDATE customer_churn
SET HourSpendOnApp = 255
WHERE HourSpendOnApp IS NULL;

UPDATE customer_churn
SET OrderAmountHikeFromlastYear = 265
WHERE OrderAmountHikeFromlastYear IS NULL;

UPDATE customer_churn
SET DaySinceLastOrder = 307
WHERE DaySinceLastOrder IS NULL;

-- fill missing values using the MODE
UPDATE customer_churn
SET Tenure = 1
WHERE Tenure IS NULL;

UPDATE customer_churn
SET CouponUsed = 1
WHERE CouponUsed IS NULL;

UPDATE customer_churn
SET OrderCount = 2
WHERE OrderCount IS NULL;

-- HANDLE OUTLIERS
DELETE FROM customer_churn
WHERE WarehouseToHome > 100;

-- FIX INCONSISTENT VALUES
UPDATE customer_churn
SET PreferredLoginDevice = 'Mobile Phone'
WHERE PreferredLoginDevice = 'Phone';

UPDATE customer_churn
SET PreferedOrderCat = 'Mobile Phone'
WHERE PreferedOrderCat = 'Mobile';

UPDATE customer_churn
SET PreferredPaymentMode = 'Cash on Delivery'
WHERE PreferredPaymentMode = 'COD';

UPDATE customer_churn
SET PreferredPaymentMode = 'Credit Card'
WHERE PreferredPaymentMode = 'CC';

-- VERIFY DATA CLEANING
SELECT
    SUM(Tenure IS NULL) AS Missing_Tenure,
    SUM(WarehouseToHome IS NULL) AS Missing_Warehouse,
    SUM(HourSpendOnApp IS NULL) AS Missing_Hours,
    SUM(OrderAmountHikeFromlastYear IS NULL) AS Missing_Hike,
    SUM(CouponUsed IS NULL) AS Missing_Coupons,
    SUM(OrderCount IS NULL) AS Missing_Orders,
    SUM(DaySinceLastOrder IS NULL) AS Missing_Days
FROM customer_churn;