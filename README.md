# Online Retail Data Engineering Capstone Project

## Project Overview

This project demonstrates the use of SQL and PostgreSQL to manage, query, and analyse retail sales data.

The project involves importing customer, product, and order datasets into a PostgreSQL database and performing data analysis using different SQL techniques.

## Tools and Technologies

- PostgreSQL 18
- pgAdmin 4
- Visual Studio Code
- SQL
- Git and GitHub

## Dataset

The project uses three CSV datasets:

- SQL_Project_Customers.csv
- SQL_Project_Products.csv
- SQL_Project_Orders.csv

The database contains:

- 150 customers
- 20 products
- 6,000 orders

## Project Tasks

### Question 1: Filtering and Aggregation
Analysed completed online sales in Lagos and Abuja between January and June 2026.

### Question 2: Joins and Customer Segmentation
Analysed customer orders and spending, classified customers by spending level, and identified the highest-spending customer.

### Question 3: Common Table Expressions and Subqueries
Calculated average order value across product categories and identified the category with the highest average order value.

### Question 4: Window Functions
Ranked regions based on their completed sales performance.

### Question 5: Views, Indexes, Transactions and Functions
- Created the `vw_completed_sales` view.
- Identified the product with the highest completed sales.
- Created the `idx_orders_customer_id` index.
- Demonstrated UPDATE and ROLLBACK.
- Created the `fn_customer_order_summary` PostgreSQL function.

## Key Findings

- Question 1: Total sales of 118,392,967.67 from 303 qualifying orders.
- Question 2: 150 qualifying customers; Grace Wilson recorded the highest spending of 32,870,570.67.
- Question 3: Technology recorded the highest average order value of approximately 717,582.74.
- Question 4: Accra ranked first, followed by Lagos.
- Question 5: Laptop recorded the highest completed sales of 735,268,212.72.

## Repository Structure

```text
online-retail-data-platform/
│
├── data/
│   ├── raw/
│   └── staging/
│
├── scripts/
├── sql/
├── dbt/
├── docs/
├── tests/
├── README.md
├── requirements.txt
├── .gitignore
└── .env.example