# README.md
Part 1 — Data Foundations: SQL Extraction, Cleaning &amp; Outlier Audit

# Northwind MySQL Capstone project

## Project Overview:

This project demonstrate SQL data extraction, data cleaning using Python Pandas, and outlier audit

-----------------------------------------------------------------------------------------------------

# Dataset

Database used: Northwind

Tables used:   1. Customers
               2. Orders

Relationship: c.customerid to o.customerid

Type of Relationship: One customer to Many orders (1:M)

-----------------------------------------------------------------------------------------------------

# SQL Tasks Completed

# TASK 2
1. WHERE IN
2. WHERE NOT IN
3. WHERE BETWEEN AND
4. ORDER BY ASC DESC
5. NOT EXISTS
6. LIKE

# TASK 3
1. Aggregate functions - COUNT() and AVG ()
2. GROUP BY with HAVING

# TASK 4
1. INNER JOIN - Returns only customers having orders
2. LEFT JOIN - Returns all customers even if order does not exists

# TASK 5
Validate referential integrity before analysis
a) COUNT(DISTINCT CustomerID)
b) Child Count - Orders per customer
c) Orphan check - Relationship found as 1:Many and No orphan records found.

# TASK 6
Exported the results of my Task 4 join (or an aggregated view built on it) to a CSV file.

---------------------------------------------------------------------------------------------------------

# (TASK 8) - Data Cleaning

Python library used - Pandas

Steps - 
1. Import Pandas library and loaded CSV file
2. Missing Value Analysis - Count and Percentage of Missing Values
3. Median imputation for numeric column
4. Mode imputation for categorical column
5. Detecting and removal of duplicate rows

Findings - After cleaning isnull().sum() returns zero for every column.

--------------------------------------------------------------------------------------------------------

# (TASK 8) - Outlier Audit

Continuous numeric measure - Freight

# Method 1: IQR Method

Computed - 
- Q1
- Q3
- IQR
- Lower Fence
- Upper Fence
- Outliers - Rows outside fence are outliers

# Method 2: Z-score Method

Computed z score for every freight value

|Z| > 3 are flagged as outliers

No outlier detected in both the methods.

-------------------------------------------------Thank You--------------------------------------------



