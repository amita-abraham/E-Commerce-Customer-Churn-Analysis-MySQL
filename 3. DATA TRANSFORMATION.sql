USE ecomm;

-- Rename columns
ALTER TABLE customer_churn
RENAME COLUMN PreferedOrderCat TO PreferredOrderCat;

ALTER TABLE customer_churn
RENAME COLUMN HourSpendOnApp TO HoursSpentOnApp;

-- Add new columns
ALTER TABLE customer_churn
ADD ComplaintReceived VARCHAR(3),
ADD ChurnStatus VARCHAR(10);

-- Populate the new columns
UPDATE customer_churn
SET ComplaintReceived =
    CASE WHEN Complain = 1 THEN 'Yes' ELSE 'No' END;

UPDATE customer_churn
SET ChurnStatus =
    CASE WHEN Churn = 1 THEN 'Churned' ELSE 'Active' END;

-- Drop the original columns
ALTER TABLE customer_churn
DROP COLUMN Churn,
DROP COLUMN Complain;

-- VERIFY 
SELECT * FROM customer_churn LIMIT 10;
DESCRIBE customer_churn;