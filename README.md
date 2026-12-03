# PR.1-Data-Digger
🕵️ Data Digger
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

The database contains four relational tables:
  Table                               Purpose
  customers                         Stores customer details

  orders                            Stores customer order information

  products                          Stores product details, prices, and
stock
order_details                     Stores products and quantities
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
📋 Tables and Operations
1️⃣ Customers Table
Fields: customer_id, name, email, address

Operations performed: - ➕ Inserted 8 sample customer records. - 📄
Retrieved all customer details. - ✏️ Updated a customer's address. - 🗑️
Deleted a customer using customer_id. - 🔎 Retrieved customers whose
name is Alice.
2️⃣ Orders Table
Fields: order_id, customer_id, order_date, total_amount

Operations performed: - ➕ Inserted 7 sample order records. - 📄
Retrieved all orders. - 🔎 Retrieved orders for a specific customer. -
✏️ Updated an order's total amount. - 🗑️ Deleted an order using
order_id. - 📅 Retrieved orders within a specified date range using
BETWEEN. - 📊 Calculated the highest, lowest, and average order amount
using MAX(), MIN(), and AVG().
3️⃣ Products Table
Fields: product_id, product_name, price, stock

Operations performed: - ➕ Inserted 8 sample product records. - 📄
Retrieved all product details. - ↕️ Sorted products by price in
descending order using ORDER BY. - ✏️ Updated the price of a specific
product. - 🗑️ Deleted products that were out of stock. - 💰 Retrieved
products priced between ₹500 and ₹2,000. - 🏆 Retrieved the most
expensive and cheapest products using MAX() and MIN() with
subqueries.
4️⃣ OrderDetails Table
Fields: order_detail_id, order_id, product_id, quantity,
subtotal

Operations performed: - ➕ Inserted 7 sample order-detail records. - 📄
Retrieved all order details. - 🔎 Retrieved details for a specific
order. - 💵 Calculated total revenue using SUM(). - 🏆 Retrieved the
top 3 most ordered products using SUM(), GROUP BY, ORDER BY, and
LIMIT. - 🔢 Counted how many order-detail records contain a specific
product using COUNT().
🧠 SQL Concepts Practised
  Concept             Usage in Project
  CREATE DATABASE   Create the database
CREATE TABLE      Define table structures
PRIMARY KEY       Uniquely identify records
FOREIGN KEY       Connect related tables
INSERT INTO       Add sample records
SELECT            Retrieve records
UPDATE            Modify existing records
DELETE            Remove selected records
WHERE             Filter records
BETWEEN           Filter a range of values
ORDER BY          Sort query results
GROUP BY          Group records for aggregation
LIMIT             Restrict the number of returned rows
SUM()             Calculate totals
COUNT()           Count records
MAX() / MIN()   Find maximum and minimum values
AVG()             Calculate averages
Subqueries          Retrieve products matching maximum or minimum prices
▶️ How to Run the Project
1. Install and open MySQL Workbench or another MySQL client.
2. Open a new SQL query tab.
3. Paste the project SQL script.
4. Execute the script in the correct order, starting with database
   creation and followed by the table creation, inserts, and
   operations.
5. Review the result grids to verify the query outputs.
Important: The script inserts fixed IDs and creates tables without
IF NOT EXISTS. Run it on a fresh database, or reset the existing
project tables/database before executing it again. The script also
includes SET SQL_SAFE_UPDATES = 0 before the stock-based delete
operation.
📌 Project Notes
- The sample records are created for learning and demonstration.
- The Orders date filter uses the fixed date range written in the SQL
  script.
- COUNT(*) counts matching order-detail records, while
  SUM(quantity) calculates the total units sold.
- The project uses Product IDs in the top-products and
  product-sales-count results; displaying product names is not
  required by the stated project scope.
- For realistic business data, each order's total_amount should be
  reconciled with the sum of its related order-detail subtotals. The
  current sample values are not fully consistent on this point.
🚀 Learning Outcome
Through this project, I gained practical experience in:
- Creating and managing relational databases in MySQL.
- Understanding table relationships and referential integrity.
- Performing CRUD operations.
- Writing queries using SQL clauses and operators.
- Applying aggregate functions to analyse data.
- Using grouping, sorting, limits, and subqueries to retrieve useful
  insights.
👩‍💻 Project: Data Digger
Domain: E-Commerce Store
Database: MySQL
Project Type: Beginner SQL Practice Project

⭐ Built to strengthen practical SQL and relational database concepts.