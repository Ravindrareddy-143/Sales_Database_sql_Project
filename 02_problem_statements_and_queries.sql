-- SALES DATABASE PROJECT
-- FILE 2: PROBLEM STATEMENTS AND SQL QUERIES
-- Run FILE 1 (01_create_tables_and_insert_data.sql) before running this file.
-- Database: sales
-- Level: 10 Basic questions + 10 Intermediate questions.
-- Topics: SELECT, WHERE, ORDER BY, GROUP BY, COUNT, SUM, AVG, JOIN, HAVING, LIMIT.

USE sales;

-- BASIC LEVEL QUESTIONS

-- 1.List all customers along with their email and city.

SELECT CONCAT(FirstName, ' ', LastName) AS Full_Name, Email, City 
FROM customers;




-- 2.Find the total number of customers in each country. 

SELECT Country, COUNT(CustomerID) As cnt 
FROM customers
GROUP BY Country 
ORDER BY cnt DESC;



-- 3.Show all products with their sale price and market price. 

SELECT Product , Sale_Price , Market_price 
FROM products ;



-- 4.List all active categories.

SELECT CategoryName, Active 
FROM category 
WHERE Active = 'Yes' ;


-- 5.Retrieve all payment methods that are allowed. 

SELECT PaymentType , Allowed
FROM payments 
WHERE Allowed = 'Yes';



-- 6.Display all orders along with the order date and ship date.

SELECT OrderID, OrderDate, ShipDate
FROM orders;



-- 7. Find the number of products in each sub-category.

SELECT Sub_Category, COUNT(ProductID) AS cnt 
FROM products 
GROUP BY Sub_Category
ORDER BY cnt DESC;



-- 8.List all suppliers along with their company name and phone number.

SELECT SupplierID, CompanyName, Phone 
FROM suppliers ;



-- 9.Get the most recent customers (based on DateEntered).

SELECT CustomerID, FirstName, DateEntered 
FROM customers
ORDER BY DateEntered DESC;



-- 10.Find all products that have a sale price less than their market price.

SELECT ProductID, Product, Sale_Price, Market_Price 
FROM products 
WHERE Sale_Price < Market_Price ;



-- Intermediate Level Questions

-- 11.Get the total quantity sold for each product using OrderDetails.

SELECT Product, SUM(Quantity) AS total_quantity 
FROM products AS p LEFT JOIN OrderDetails AS od 
ON p.ProductID = od.ProductID
GROUP BY Product 
ORDER BY total_quantity DESC ;



-- 12.List customers who have placed at least one order (JOIN Orders and Customers).

SELECT c.CustomerID, c.FirstName, COUNT(o.OrderID) AS cnt 
FROM customers AS c JOIN orders AS o 
ON c.CustomerID = o.CustomerID 
GROUP BY c.CustomerID, c.FirstName
HAVING COUNT(o.OrderID) >=1
ORDER BY cnt DESC ;

-- 13.Find the number of orders placed by each customer.

SELECT c.CustomerID, COUNT(o.OrderID) AS cnt 
FROM customers AS c LEFT JOIN orders AS o 
ON c.CustomerID = o.CustomerID 
GROUP BY c.CustomerID 
ORDER BY cnt DESC ;



-- 14.Show total sales (Quantity * Sale_Price) per product.

SELECT p.ProductID, p.Product, SUM(od.Quantity*p.Sale_Price) AS total_Sales 
FROM products AS p JOIN orderdetails AS od 
ON p.ProductID = od.ProductID 
GROUP BY p.ProductID, p.Product
ORDER BY total_sales DESC, p.Product ASC ;



-- 15.Display the total number of orders shipped by each shipper.

SELECT s.ShipperID, s.CompanyName, COUNT(o.OrderID) AS cnt 
FROM shippers AS s JOIN orders AS o 
ON o.ShipperID = s.ShipperID 
GROUP BY s.ShipperID, s.CompanyName
ORDER BY cnt DESC, s.CompanyName ASC ;



-- 16.List products along with their category names.

SELECT c.CategoryName, p.Product 
FROM Category AS c JOIN Products AS p 
ON p.Category_ID = c.CategoryID 
ORDER BY c.CategoryName ASC;



-- 17.Get the average sale price of products in each category.

SELECT c.CategoryName, AVG(p.Sale_Price) AS average_sale_price
FROM Category AS c JOIN Products AS p 
ON p.Category_ID = c.CategoryID 
GROUP BY c.CategoryName
ORDER BY c.CategoryName ASC;



-- 18.Find suppliers who supply more than 5 different products.

SELECT s.SupplierID, s.CompanyName, COUNT(DISTINCT p.ProductID) AS cnt
FROM Suppliers AS s JOIN OrderDetails AS od 
ON s.SupplierID = od.SupplierID 
JOIN Products AS p ON od.ProductID = p.ProductID 
GROUP BY s.SupplierID, s.CompanyName
HAVING COUNT(DISTINCT p.ProductID) > 5
ORDER BY cnt DESC ;



-- 19.Display customers and their total amount spent across all orders.

SELECT c.CustomerID, CONCAT(FirstName,' ',LAstName) AS Fullname, 
SUM(od.Quantity * p.Sale_Price) AS total_amount_spent 
FROM customers AS c JOIN Orders AS o 
ON c.CustomerID = o.CustomerID JOIN OrderDetails AS od 
ON o.OrderID = od.OrderID JOIN Products AS p 
ON p.ProductID = od.ProductID 
GROUP BY c.CustomerID, Fullname 
ORDER BY total_amount_spent DESC ;



-- 20.Find the top 5 products with the highest total sales value.

SELECT p.ProductID, p.Product,
       SUM(od.Quantity * p.Sale_Price) AS total_Sales_value
FROM products AS p
JOIN OrderDetails AS od
    ON p.ProductID = od.ProductID
GROUP BY p.ProductID, p.Product
ORDER BY total_Sales_value DESC
LIMIT 5;
