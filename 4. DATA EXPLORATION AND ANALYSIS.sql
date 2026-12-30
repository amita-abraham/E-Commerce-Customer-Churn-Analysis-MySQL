-- DATA EXPLORATION AND ANALYSIS
SELECT* FROM CUSTOMER_CHURN;
-- ➢ Retrieve the count of churned and active customers from the dataset.
SELECT ChurnStatus, COUNT(*) AS CustomerCount
FROM customer_churn GROUP BY ChurnStatus;

-- ➢ Display the average tenure and total cashback amount of customers who churned.
SELECT ROUND(AVG(TENURE)) AS AVERAGE_TENURE, SUM(CASHBACKAMOUNT) AS TOTAL_CASHBACK 
FROM CUSTOMER_CHURN WHERE CHURNSTATUS = "Churned";

-- ➢ Determine the percentage of churned customers who complained.
SELECT ROUND(SUM(CASE WHEN COMPlAINTRECEIVED = "Yes" THEN 1 ELSE 0 END) * 100 /COUNT(*),2) AS COMPLAINTPERCENTAGE
FROM CUSTOMER_CHURN
WHERE CHURNSTATUS = "Churned";

-- ➢ Identify the city tier with the highest number of churned customers whose preferred order category is Laptop & Accessory.
SELECT CITYTIER , COUNT(*) AS CHURNED_CUSTOMERS
FROM CUSTOMER_CHURN 
WHERE CHURNSTATUS = "Churned" AND PREFERREDORDERCAT = "Laptop & Accessory"
GROUP BY CITYTIER 
ORDER BY CHURNED_CUSTOMERS DESC 
LIMIT 1;

-- ➢ Identify the most preferred payment mode among active customers.
SELECT PREFERREDPAYMENTMODE, COUNT(*) AS PAYMENTS_COUNT
FROM CUSTOMER_CHURN 
WHERE CHURNSTATUS = "Active"
GROUP BY PREFERREDPAYMENTMODE
ORDER BY PAYMENTS_COUNT DESC
LIMIT 1;

-- ➢ Calculate the total order amount hike from last year for customers who are single and prefer mobile phones for ordering.
SELECT SUM(ORDERAMOUNTHIKEFROMLASTYEAR) AS TOTAL_OAHFLY
FROM CUSTOMER_CHURN 
WHERE MARITALSTATUS = "Single" AND PREFERREDLOGINDEVICE = "Mobile Phone";

-- ➢ Find the average number of devices registered among customers who used UPI as their preferred payment mode.
SELECT AVG(NUMBEROFDEVICEREGISTERED) AS AVERAGE_NUMBER_OF_DEVICES_REGISTERED_UPI
FROM CUSTOMER_CHURN 
WHERE PREFERREDPAYMENTMODE = "UPI";

-- ➢ Determine the city tier with the highest number of customers.
SELECT CITYTIER, COUNT(*) AS TOTAL_CUSTOMERS
FROM CUSTOMER_CHURN 
GROUP BY CITYTIER
ORDER BY TOTAL_CUSTOMERS DESC
LIMIT 1;

-- ➢ Identify the gender that utilized the highest number of coupons.
SELECT GENDER,SUM(COUPONUSED) AS TOTAL_COUPONS_USED
FROM CUSTOMER_CHURN 
GROUP BY GENDER 
ORDER BY TOTAL_COUPONS_USED DESC
LIMIT 1;

-- ➢ List the number of customers and the maximum hours spent on the app in each preferred order category.
SELECT PREFERREDORDERCAT, COUNT(*) AS NUMBER_OF_CUSTOMERS, MAX(HOURSSPENTONAPP) AS MAX_HOURS_SPENT 
FROM CUSTOMER_CHURN 
GROUP BY PREFERREDORDERCAT;

-- ➢ Calculate the total order count for customers who prefer using credit cards and have the maximum satisfaction score.
SELECT SUM(ORDERCOUNT) AS TOTAL_ORDER_COUNT 
FROM CUSTOMER_CHURN 
WHERE PREFERREDPAYMENTMODE ="Credit Card" AND SATISFACTIONSCORE="5";

-- ➢ What is the average satisfaction score of customers who have complained?
SELECT ROUND(AVG(SATISFACTIONSCORE),2)
FROM CUSTOMER_CHURN 
WHERE COMPLAINTRECEIVED = "Yes";

-- ➢ List the preferred order category among customers who used more than 5 coupons.
SELECT PREFERREDORDERCAT, COUNT(*) AS NUMBER_OF_CUSTOMERS
FROM CUSTOMER_CHURN 
WHERE COUPONUSED > 5
GROUP BY PREFERREDORDERCAT
ORDER BY NUMBER_OF_CUSTOMERS DESC;

-- ➢ List the top 3 preferred order categories with the highest average cashback amount.
SELECT PREFERREDORDERCAT, AVG(CASHBACKAMOUNT) AS AVG_CASHBACK 
FROM CUSTOMER_CHURN 
GROUP BY PREFERREDORDERCAT
ORDER BY AVG_CASHBACK DESC 
LIMIT 3;

-- ➢ Find the preferred payment modes of customers whose average tenure is 10 months and have placed more than 500 orders.
SELECT PREFERREDPAYMENTMODE, AVG(TENURE)
FROM CUSTOMER_CHURN 
WHERE ORDERCOUNT > 500
GROUP BY PREFERREDPAYMENTMODE 
HAVING AVG(TENURE) = 10;

-- ➢ Categorize customers based on their distance from the warehouse to home such as 'Very Close Distance' for distances <=5km, 
-- 'Close Distance' for <=10km,'Moderate Distance' for <=15km, and 'Far Distance' for >15km. Then, display the churn status breakdown 
-- for each distance category.
SELECT CASE
        WHEN WarehouseToHome <= 5 THEN 'Very Close'
        WHEN WarehouseToHome <= 10 THEN 'Close'
        WHEN WarehouseToHome <= 15 THEN 'Moderate'
        ELSE 'Far'
    END AS DistanceCategory, ChurnStatus, COUNT(*) AS CustomerCount
FROM customer_churn
GROUP BY DistanceCategory, ChurnStatus;

-- ➢ List the customer’s order details who are married, live in City Tier-1, and their order counts are more than the average number 
-- of orders placed by all customers.
SELECT * 
FROM CUSTOMER_CHURN 
WHERE MARITALSTATUS = "MARRIED" AND CITYTIER = "1"
AND ORDERCOUNT > (SELECT AVG(ORDERCOUNT) FROM CUSTOMER_CHURN);