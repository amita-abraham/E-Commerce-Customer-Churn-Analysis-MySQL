# E-Commerce Customer Churn Analysis | MySQL

## Project Overview
This project focuses on analysing customer churn in an e-commerce business using **MySQL**. The objective is to understand customer behaviour, identify patterns associated with churn, and explore factors influencing customer retention.

The project involves data cleaning, transformation, and exploratory data analysis using SQL queries to derive meaningful business insights.

## Objectives
- Clean and prepare raw customer data for analysis.
- Handle missing values using mean and mode imputation.
- Standardise inconsistent categorical values.
- Transform existing columns and create new analytical attributes.
- Analyse customer churn and active customer distribution.
- Explore customer behaviour based on payment preferences, order categories, coupon usage, and cashback.
- Examine the relationship between customer satisfaction, complaints, and churn.

## Tools & Technologies
- **Database:** MySQL
- **SQL Concepts:** SELECT, WHERE, GROUP BY, ORDER BY, HAVING, aggregate functions, CASE WHEN, subqueries, UPDATE, DELETE, ALTER TABLE.

## Project Workflow

### 1. Data Cleaning
- Imputed missing numerical values using mean.
- Imputed missing categorical/discrete values using mode.
- Removed records with warehouse-to-home distance greater than 100.
- Standardised device names and payment mode values.

### 2. Data Transformation
- Renamed columns for consistency.
- Created `ComplaintReceived` to classify customers based on complaint status.
- Created `ChurnStatus` to distinguish churned and active customers.
- Removed redundant original columns after transformation.

### 3. Exploratory Data Analysis
Performed SQL analysis to investigate:
- Churned versus active customers.
- Average tenure and total cashback among churned customers.
- Percentage of churned customers who complained.
- City tiers with the highest churn in specific product categories.
- Preferred payment methods among active customers.
- Coupon usage across genders.
- Customer distribution and app usage across order categories.
- Average cashback by product category.
- Customer satisfaction and complaint patterns.
- Warehouse distance categories and churn distribution.
- Ordering behaviour based on marital status and city tier.

## Key SQL Concepts Demonstrated
- Data aggregation using `SUM()`, `AVG()`, `COUNT()`, and `MAX()`.
- Data grouping and sorting.
- Conditional logic using `CASE WHEN`.
- Filtering using `WHERE` and `HAVING`.
- Subqueries.
- Data manipulation and schema modification.

## Dataset
The project uses an e-commerce customer churn dataset containing customer demographics, purchasing behaviour, payment preferences, satisfaction scores, complaints, and churn information.

## Learning Outcomes
- Developed practical experience in SQL-based data cleaning and transformation.
- Improved understanding of aggregate functions and subqueries.
- Applied exploratory data analysis techniques to a real-world business problem.
- Learned to translate business questions into SQL queries.

## Conclusion
This project demonstrates how SQL can be used to prepare, transform, and analyse customer data to understand churn behaviour and uncover insights that can support customer retention strategies.
