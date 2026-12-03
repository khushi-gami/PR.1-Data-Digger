project video link : https://drive.google.com/file/d/1441QscBEgvnl3r7DetqfV1kpEm_1qW5C/view?usp=sharing
# PR.1-Data-Digger

📦 E-Commerce Store --- MySQL Database Project
A practical SQL project focused on designing, managing, and querying a
relational database for an E-Commerce Store.

📌 Project Overview
Data Digger is a hands-on MySQL project created to practise database
management and SQL query execution. The project uses four related tables
to store customer, order, product, and order-detail information.

It demonstrates how relational databases work and provides practical
experience with CRUD operations, SQL clauses, operators, aggregate
functions, primary keys, and foreign keys.

🎯 Objectives

- 🗃️ Create and manage a relational MySQL database.
- ➕ Insert and retrieve records from multiple tables.
- ✏️ Update existing records and delete selected records.
- 🔗 Establish relationships using Primary Keys and Foreign Keys.
- 📊 Analyse order and product data using aggregate functions.
- 🔍 Retrieve meaningful information using filtering, sorting,
  grouping, and subqueries.

  🧰 Technologies Used
- Database: MySQL
- Language: SQL
- Concepts: CRUD, DDL, DML, DQL, Primary Key, Foreign Key, WHERE,
  BETWEEN, ORDER BY, GROUP BY, LIMIT, Subqueries, Aggregate Functions
  
  🗂️ Database Structure
  Database name: project1


📋Table Purpose :
The database contains four relational tables:
1. customers Stores customer details
2. orders Stores customer order information
3. products Stores product details, prices, and stock
4. order_details Stores products and quantities

associated with each order
🔗 Table Relationships

- One customer can have multiple orders.
- Each order belongs to a customer.
- Each order-detail record refers to an existing order.
- Each order-detail record refers to an existing product.
  Foreign key relationships:
- orders.customer_id → customers.customer_id
- order_details.order_id → orders.order_id
- order_details.product_id → products.product_id

📋 Tables and Operations :

1️⃣ Customers Table :
 * Fields: customer_id, name, email, address

Operations performed : 
- ➕ Inserted 8 sample customer records. 
- 📄 Retrieved all customer details. 
- ✏️ Updated a customer's address. 
- 🗑️ Deleted a customer using customer_id.  
- 🔎 Retrieved customers whose name is Alice.

2️⃣ Orders Table :
 * Fields: order_id, customer_id, order_date, total_amount

Operations performed : 
- ➕ Inserted 7 sample order records. 
- 📄 Retrieved all orders. 
- 🔎 Retrieved orders for a specific customer. 
- ✏️ Updated an order's total amount. 
- 🗑️ Deleted an order using order_id. 
- 📅 Retrieved orders within a specified date range usingBETWEEN. 
- 📊 Calculated the highest, lowest, and average order amount
  using MAX(), MIN(), and AVG().

3️⃣ Products Table :
* Fields: product_id, product_name, price, stock

Operations performed : 
- ➕ Inserted 8 sample product records.
- 📄 Retrieved all product details. 
- ↕️ Sorted products by price in descending order using ORDER BY. 
- ✏️ Updated the price of a specific product. 
- 🗑️ Deleted products that were out of stock. 
- 💰 Retrieved products priced between ₹500 and ₹2,000. 
- 🏆 Retrieved the most expensive and cheapest products using MAX() and MIN() with subqueries.

4️⃣ OrderDetails Table :
* Fields: order_detail_id, order_id, product_id, quantity,subtotal

Operations performed : 
- ➕ Inserted 7 sample order-detail records. 
- 📄 Retrieved all order details. 
- 🔎 Retrieved details for a specific order.  
- 💵 Calculated total revenue using SUM(). 
- 🏆 Retrieved the top 3 most ordered products using SUM(), GROUP BY, ORDER BY, and LIMIT.  
- 🔢 Counted how many order-detail records contain a specific product using COUNT(). 

🔎 Concept Usage in Project :

1. CREATE DATABASE Create the database
2. CREATE TABLE Define table structures
3. PRIMARY KEY Uniquely identify records
4. FOREIGN KEY Connect related tables
5. INSERT INTO Add sample records
6. SELECT Retrieve records
7. UPDATE Modify existing records
8. DELETE Remove selected records
9. WHERE Filter records
10. BETWEEN Filter a range of values
11. ORDER BY Sort query results
12. GROUP BY Group records for aggregation
13. LIMIT Restrict the number of returned rows
14. SUM() Calculate totals
15. COUNT() Count records
16. MAX() / MIN() Find maximum and minimum values
17. AVG() Calculate averages
18. Subqueries Retrieve products matching maximum or minimum prices

📌 Project Notes :
- The sample records are created for learning and demonstration.
- The Orders date filter uses the fixed date range written in the SQL
  script.
- COUNT(\*) counts matching order-detail records, while
  SUM(quantity) calculates the total units sold.
- The project uses Product IDs in the top-products and
  product-sales-count results; displaying product names is not
  required by the stated project scope.
- For realistic business data, each order's total_amount should be
  reconciled with the sum of its related order-detail subtotals. The
  current sample values are not fully consistent on this point.

  🚀 Learning Outcome :
  Through this project, I gained practical experience in:
- Creating and managing relational databases in MySQL.
- Understanding table relationships and referential integrity.
- Performing CRUD operations.
- Writing queries using SQL clauses and operators.
- Applying aggregate functions to analyse data.
- Using grouping, sorting, limits, and subqueries to retrieve useful
  insights.

⭐ Built to strengthen practical SQL and relational database concepts.
