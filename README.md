# -E-Commerce-Sales-Analysis-Using-SQL-MySQL-
# E-Commerce Sales Analysis Using SQL (MySQL)

## Project Overview
This project focuses on analysing e-commerce sales data using **MySQL** to uncover business insights relating to sales performance, customer purchasing behaviour, product categories, and monthly order trends.

The goal was to transform raw transaction data into meaningful insights that can support better business decisions and improve overall sales performance.

## Business Objectives
The analysis aimed to answer the following business questions:

- What is the total revenue generated?
- How many orders were placed?
- How many unique customers made purchases?
- Which product categories generate the highest revenue?
- Which product subcategories have the highest sales?
- Which months record the highest number of orders?
- Which customers contribute the most revenue?
- What patterns can be identified in customer purchasing behaviour?

## Dataset Description
The dataset initially contained **2,000 transaction records**.

After removing exact duplicate records, the cleaned dataset contained **1,980 records**.

Key columns included:

- OrderID
- CustomerID
- OrderDate
- ProductCategory
- ProductSubCategory
- TotalAmount
- FinalAmount
- Quantity
- OrderDayOfWeek

## Tools and Technologies
- **MySQL:** Data cleaning, querying, aggregation, and analysis.
- **MySQL Workbench:** SQL development and query execution.

## Data Cleaning and Preparation
The following data preparation steps were performed:

1. Imported the raw CSV dataset into MySQL.
2. Identified and removed exact duplicate records.
3. Created a separate cleaned table named `ecommerce_clean`.
4. Examined the dataset structure and column data types.
5. Converted the text-based order dates into valid date values using `STR_TO_DATE()`.
6. Prepared the dataset for business analysis.

## SQL Techniques Used
The project involved the following SQL concepts:

- SELECT statements
- DISTINCT
- COUNT() and SUM()
- GROUP BY
- ORDER BY
- HAVING ()
- Aggregate functions
- DATE_FORMAT()
- STR_TO_DATE()
- Filtering and sorting
- Revenue and order aggregation

## Key Business Insights

The analysis revealed the following:

- **Total Revenue:** The business generated approximately $454,297.76 in final sales revenue.
- **Total Orders:** 1,980 unique orders were recorded.
- **Unique Customers:** 1,572 customers made purchases.
- **Average Order Value:** Approximately $229.44.
- **Top Revenue Category:** Electronics generated the highest revenue, approximately $189,450.18.
- **Top Customer:** Customer CUST-07992 recorded the highest customer spending, approximately $5,994.20.
- **Monthly Performance:** Monthly order aggregation was used to identify the strongest and weakest months by order volume.

## Business Recommendations

Based on the findings, the following actions are recommended:

1. **Prioritise High-Revenue Categories:** Maintain adequate inventory and strengthen marketing efforts for Electronics, which contributes significantly to revenue.
2. **Improve Customer Retention:** Develop loyalty programmes and targeted promotions to encourage repeat purchases.
3. **Monitor Monthly Performance:** Track monthly order volumes to identify seasonal patterns and support better sales planning.
4. **Focus on High-Value Customers:** Introduce personalised offers and retention strategies for customers with high spending.
5. **Optimise Product Strategy:** Monitor product subcategory performance to identify opportunities for cross-selling and product promotion.

## Conclusion
This project demonstrates how SQL can be used to clean, organise, and analyse transactional data to answer important business questions.

Through MySQL, I was able to transform raw e-commerce records into actionable insights that can help businesses understand revenue performance, customer behaviour, and product sales trends.

## Skills Demonstrated
- SQL Data Cleaning
- Data Analysis
- Data Aggregation
- Business Intelligence
- Customer Analysis
- Sales Performance Analysis
- Problem-Solving
- Data-Driven Decision Making
