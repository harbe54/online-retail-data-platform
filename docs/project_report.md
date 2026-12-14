SQL DATA ENGINEERING CAPSTONE PROJECT

Retail Data Pipeline & SQL Processing

Platform: PostgreSQL 18 / pgAdmin 4
Group: Group 6
Project Submission: Individual Submission
Group Leader: Raji Habeebat Opeyemi
Email: habeebatopeyemiraji@gmail.com

---

1. Introduction

This project focuses on the use of SQL and PostgreSQL to manage, process, and analyse retail sales data.

The project involves working with three datasets containing customer, product, and order information. These datasets were imported into a PostgreSQL database to perform data exploration, data analysis, and business-related queries.

The aim of the project is to demonstrate practical SQL skills and understand how structured retail data can be used to generate meaningful business insights.

Project Scope

This submission documents the PostgreSQL database setup, CSV data ingestion, relational database design, data validation, and SQL-based analysis phases of the project.

The work presented focuses on the SQL and database components completed using PostgreSQL and pgAdmin 4. The additional Python-based extraction pipeline, data warehouse implementation, and dbt transformation components of the expanded project guide were not completed as part of this submission.

---

2. Project Objectives

The main objectives of this project are to:

1. Create a PostgreSQL database for retail data.
2. Import customer, product, and order datasets into the database.
3. Explore and examine the structure and quality of the datasets.
4. Use SQL queries to analyse sales performance and customer spending.
5. Apply SQL techniques such as filtering, aggregation, joins, CTEs, subqueries, and window functions.
6. Create database objects, including views, indexes, and functions.
7. Demonstrate transaction management using UPDATE and ROLLBACK.
8. Generate meaningful insights from the retail dataset.

---

3. Tools and Technologies

The following tools and technologies were used during the project:

Tool/Technology| Purpose
PostgreSQL 18| Relational database management and SQL query execution
pgAdmin 4| Database administration and query interface
Visual Studio Code| Writing and organising SQL scripts and documentation
SQL| Data querying, transformation, and analysis
Git| Version control
GitHub| Project hosting and collaboration
CSV| Storage and import format for the datasets

---

4. Dataset Description

The project uses three CSV files containing retail business information.

Dataset| Description| Number of Records
SQL_Project_Customers.csv| Customer information, including names, regions, segments, and signup dates| 150
SQL_Project_Products.csv| Product information, including names, categories, and unit prices| 20
SQL_Project_Orders.csv| Order transactions, including dates, quantities, prices, discounts, and sales channels| 6,000

The three datasets were imported into PostgreSQL and stored in their respective relational tables:

- "customers"
- "products"
- "orders"

The orders table is connected to the customers and products tables through foreign key relationships.

---

5. Database Design

The project uses a relational database structure consisting of three main tables.

Customers Table

Stores customer information such as:

- Customer ID
- Customer name
- Region
- Customer segment
- Signup date

Products Table

Stores product information such as:

- Product ID
- Product name
- Category
- Unit price

Orders Table

Stores transaction information such as:

- Order ID
- Order date
- Customer ID
- Product ID
- Quantity
- Unit price
- Discount rate
- Total amount
- Order status
- Sales channel

Table Relationships

The database uses primary keys and foreign keys to establish relationships between tables.

- "customers.customer_id" is referenced by "orders.customer_id".
- "products.product_id" is referenced by "orders.product_id".

These relationships allow customer and product information to be connected to individual order transactions.

---

6. Data Import and Quality Checks

The three CSV datasets were imported into their respective PostgreSQL tables using pgAdmin 4.

After importing the data, several checks were performed to assess data quality and consistency.

The checks included:

1. Verifying the total number of records in each table.
2. Checking for missing values in important order fields.
3. Checking relationships between orders, customers, and products.
4. Examining order statuses and sales channels.
5. Checking for negative or zero sales amounts.
6. Checking for invalid order quantities.

Data Validation Results

- Total customers: 150
- Total products: 20
- Total orders: 6,000
- Orders successfully matched to customers: 6,000
- Orders successfully matched to products: 6,000
- Missing values in the checked order fields: 0
- Negative or zero order amounts: 0
- Invalid order quantities: 0

These checks confirmed that the imported data was suitable for the subsequent SQL analysis.

---

7. SQL Analysis and Queries

Five major analytical tasks were completed using PostgreSQL.

Question 1: Sales Filtering and Aggregation

Analysed completed online orders from Lagos and Abuja between January 1 and June 30, 2026, using Web and Mobile sales channels.

Results:

- Total sales: ₦118,392,967.67
- Qualifying orders: 303

Question 2: Customer Spending Analysis

Used joins, aggregation, CASE statements, and HAVING clauses to analyse customer spending and identify qualifying customers.

Results:

- Qualifying customers: 150
- Highest-spending customer: Grace Wilson
- Highest spending: ₦32,870,570.67

Question 3: Average Order Value by Category

Used Common Table Expressions and aggregation to calculate average order value across product categories.

Results:

- Highest average order value category: Technology
- Average order value: ₦717,582.74

Question 4: Regional Sales Ranking

Applied window functions to rank regions according to completed sales.

Results:

Rank| Region| Total Sales
1| Accra| ₦521,590,675.19
2| Lagos| ₦466,903,695.80
3| Abuja| ₦410,006,856.52
4| London| ₦346,007,257.55
5| Nairobi| ₦332,300,805.30
6| Manchester| ₦327,483,138.93

Lagos ranked second in completed sales.

Question 5: Database Objects and Transactions

Created a completed sales view, an index, and a PostgreSQL function. Also demonstrated UPDATE and ROLLBACK.

Results:

- View created: "vw_completed_sales"
- Highest-selling product: Laptop
- Total completed sales for Laptop: ₦735,268,212.72
- Index created: "idx_orders_customer_id"
- Function created: "fn_customer_order_summary"
- UPDATE and ROLLBACK successfully demonstrated.

---

8. Challenges and Solutions

During the project, a number of technical challenges were encountered.

8.1 Database Installation and Configuration

PostgreSQL and pgAdmin required proper installation and configuration before database operations could begin.

Solution: PostgreSQL was installed, the local server was registered in pgAdmin, and the database connection was successfully established.

8.2 CSV Data Import

The datasets needed to be imported with the correct file format and column settings.

Solution: The CSV import settings were configured in pgAdmin, and the imported record counts were verified.

8.3 SQL Query Development

Some analytical tasks required the use of more advanced SQL concepts, including joins, CTEs, window functions, and database functions.

Solution: The queries were developed, executed, tested, and corrected where necessary.

8.4 Transaction Management

It was important to demonstrate data modification without permanently changing the original dataset.

Solution: An UPDATE operation was performed inside a transaction and reversed using ROLLBACK.

---

9. Project Outcomes

The project successfully demonstrated the use of PostgreSQL and SQL for retail data analysis.

The major outcomes include:

- Successful creation of a relational database with three connected tables.
- Successful import and validation of 6,000 order records.
- Analysis of customer spending and regional sales performance.
- Identification of the product and category with the strongest sales metrics.
- Successful creation and testing of a database view, index, and function.
- Demonstration of transaction management using UPDATE and ROLLBACK.
- Organisation of SQL scripts and project documentation in a GitHub repository.

---

10. Conclusion

This capstone project provided practical experience in relational database management and SQL-based data analysis.

Through the project, SQL techniques were applied to transform retail transaction data into meaningful business insights. It also strengthened practical skills in database design, data validation, analytical querying, transaction management, and version control.

The project demonstrates how structured retail data can support business analysis and informed decision-making.

---

11. Individual Contribution

Project Group: Group 6
Submission Type: Individual Submission
Group Leader: Raji Habeebat Opeyemi
Email: habeebatopeyemiraji@gmail.com

This submission presents my individual contribution to the Group 6 capstone project.

My contributions include:

- Setting up and organising the PostgreSQL project environment.
- Creating and managing the relational database tables.
- Importing the customer, product, and order datasets.
- Establishing database relationships using primary and foreign keys.
- Developing and executing SQL queries for the five analytical questions.
- Performing data validation and analysing retail sales information.
- Creating and documenting database objects, including views, indexes, and functions.
- Organising project files, SQL scripts, and documentation in the GitHub repository.

The work documented in this report represents the SQL and PostgreSQL components completed for the project.

GitHub Repository:
https://github.com/harbe54/online-retail-data-platform

End of Report
