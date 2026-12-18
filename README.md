# Sales Database SQL Project

## Project overview
This beginner-friendly SQL project uses a sales database containing customer, order, product, category, payment, shipper, supplier, and order-detail information. The SQL work is divided into two files so database setup and analysis practice are easy to follow.

## Project files
1. `01_create_tables_and_insert_data.sql` – creates the `sales` database, creates all 8 tables, and inserts the supplied dataset.
2. `02_problem_statements_and_queries.sql` – contains 20 problem statements and their SQL solutions: 10 Basic and 10 Intermediate.

## Database tables
- Customers
- Orders
- Category
- OrderDetails
- Payments
- Products
- Shippers
- Suppliers

## SQL concepts covered
- SELECT
- WHERE
- ORDER BY
- GROUP BY
- COUNT and DISTINCT
- SUM and AVG
- JOIN
- HAVING
- LIMIT
- CONCAT

## How to run in MySQL Workbench
1. Open MySQL Workbench and connect to your MySQL Server.
2. Open `01_create_tables_and_insert_data.sql`.
3. Execute the complete file. This creates the database, tables, and loads the supplied records.
4. Open `02_problem_statements_and_queries.sql`.
5. Execute the queries one by one, or select a query and click the execute button.
6. Check the result grid to review each answer.

**Important:** Run File 1 before File 2. File 1 includes the full INSERT statements from the uploaded SQL file, so it may take a little time to execute.

## Problem statements included

### Basic level
1. List all customers along with their email and city.
2. Find the total number of customers in each country.
3. Show all products with their sale price and market price.
4. List all active categories.
5. Retrieve all payment methods that are allowed.
6. Display all orders along with the order date and ship date.
7. Find the number of products in each sub-category.
8. List all suppliers along with their company name and phone number.
9. Get the most recent customers based on DateEntered.
10. Find products with a sale price less than their market price.

### Intermediate level
11. Get the total quantity sold for each product using OrderDetails.
12. List customers who have placed at least one order.
13. Find the number of orders placed by each customer.
14. Show total sales (Quantity × Sale_Price) per product.
15. Display the total number of orders shipped by each shipper.
16. List products along with their category names.
17. Get the average sale price of products in each category.
18. Find suppliers who supply more than 5 different products.
19. Display customers and their total amount spent across all orders.
20. Find the top 5 products with the highest total sales value.

## Notes about query corrections
A few small corrections were made to align the SQL with the wording of the questions:
- Question 9 sorts `DateEntered` in descending order so the most recent customers appear first.
- Question 18 counts distinct `ProductID` values.
- Question 20 calculates sales value as `Quantity × Sale_Price`, rather than adding each product's sale price without considering quantity.

## GitHub repository suggestion
Repository name: `sales-database-sql-project`

Suggested repository description:
`Beginner-friendly Sales Database SQL project with table creation, data insertion, and 20 SQL problem statements covering basic and intermediate queries.`

## Resume description
**Sales Database Analysis | MySQL**
Created and queried a relational sales database containing customer, order, product, category, payment, shipper, and supplier information. Practiced SQL data retrieval, filtering, grouping, aggregate functions, and joins to answer 20 business problem statements.
