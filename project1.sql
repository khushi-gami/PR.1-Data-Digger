CREATE DATABASE project1;
USE project1;

-- CUSTOMERS TABLE ================================================================
CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  name VARCHAR(50) NOT NULL,
  email VARCHAR(50) UNIQUE,
  address VARCHAR(100)
);
INSERT INTO customers VALUES
(1,"Alice","alice@gmail.com","Surat"),
(2,"Bob","bob@gmail.com","Ahmedabad"),
(3,"Charlie","charlie@gmail.com","Mumbai"),
(4,"Alice","alice2@gmail.com","Vadodara"),
(5,"David","david@gmail.com","Pune"),
(6,"Emma","emma@gmail.com","Delhi"),
(7,"Feni","feni@gmail.com","Jaipur"),
(8,"Grace","grace@gmail.com","Surat");

-- Operations on CUSTOMER TABLE ---------------------------------------------------

-- 1. Retrieve all customer details.
SELECT * FROM customers;

-- 2. Update the address of a specific customer.
UPDATE customers SET address = "Ahmedabad" WHERE customer_id = 6;

-- 3. Delete a customer using CustomerID.
DELETE from customers WHERE customer_id = 3;

-- 4. Display all customers whose name is 'Alice'.
SELECT * FROM customers WHERE name = "Alice";



-- ORDERS TABLE ======================================================================
CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  customer_id INT,
  order_date DATE,
  total_amount DECIMAL(10,2),
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
);
INSERT INTO orders VALUES 
(101,1,"2026-11-15",2500.00),
(102,2,"2026-11-20",4500.00),
(104,4,"2026-11-25",1200.00),
(105,5,"2026-11-28",6500.00),
(106,1,"2026-12-01",32000.00),
(107,7,"2026-12-10",1800.00),
(108,8,"2026-12-16",52000.00);

-- Operations on ORDERS TABLE ---------------------------------------------------

-- 1. Retrieve all orders.
SELECT * FROM orders;

-- 2. Retrieve all orders made by a specific customer.
SELECT * FROM orders WHERE customer_id = 1;

-- 3. Update the total amount of a specific order.
UPDATE orders SET total_amount = 5200.00 WHERE order_id = 108;

-- 4. Delete an order using OrderID.
DELETE FROM orders WHERE order_id = 106;

-- 5. Retrieve orders placed within the specified date range.
SELECT * FROM orders WHERE order_date BETWEEN "2026-11-03" AND "2026-12-03";

-- 6. Retrieve the highest, lowest, and average order amount.
SELECT MAX(total_amount) AS maximum , MIN(total_amount) AS minimum , AVG(total_amount) AS average FROM orders;



-- PRODUCTS TABLE ===================================================================
CREATE TABLE products (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(50) NOT NULL,
  price DECIMAL(10,2),
  stock INT
);
INSERT INTO products VALUES 
(201,"Laptop",55000.00,10),
(202,"Mouse",750.00,50),
(203,"Keyboard",1500.00,30),
(204,"Headphones",2500.00,20),
(205,"Monitor",1200.00,0),
(206,"USB Drive",500.00,100),
(207,"Webcam",1800.00,15),
(208,"Speaker",3500.00,0);

-- Operations on PRODUCTS TABLE ---------------------------------------------------

-- 1. Retrieve all product details.
SELECT * FROM products;

-- 2. Retrieve all products sorted by price in descending order.
SELECT * FROM products ORDER BY price DESC;

-- 3. Update the price of a specific product.
UPDATE products SET price = 1300 WHERE product_id = 203;

-- 4. Delete products that are out of stock.
SET SQL_SAFE_UPDATES = 0;
DELETE FROM products WHERE stock = 0;

-- 5. Retrieve products whose price is between ₹500 and ₹2000.
SELECT * FROM products WHERE price BETWEEN 500 AND 2000;

-- 6. Retrieve the most expensive product using MAX().
SELECT product_name AS expensive_product,price FROM products WHERE price = (SELECT MAX(price) FROM products);

-- 7. Retrieve the cheapest product using MIN().
SELECT product_name AS cheapest_product,price FROM products WHERE price = (SELECT MIN(price) FROM products);



-- ORDER_DETAILS TABLE =================================================================
CREATE TABLE order_details (
  order_detail_id INT PRIMARY KEY,
  order_id INT,
  product_id INT,
  quantity INT,
  subtotal DECIMAL(10,2),
  FOREIGN KEY (order_id) REFERENCES orders(order_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);
INSERT INTO order_details VALUES 
(1,101,201,1,55000.00),
(2,101,202,2,1500.00),
(3,102,203,1,1300.00),
(4,104,204,2,5000.00),
(5,105,206,3,1500.00),
(6,107,207,1,1800.00),
(7,108,201,1,55000.00);

-- Operations on ORDER_DETAILS TABLE ---------------------------------------------------

-- 1. Retrieve all order details.
SELECT * FROM order_details;

-- 2. Retrieve all order details for a specific order.
SELECT * FROM order_details WHERE order_id = 101;

-- 3. Calculate the total revenue generated from all orders using SUM().
SELECT SUM(subtotal) AS total_revenue FROM order_details;	

-- 4. Retrieve the top 3 most ordered products based on total quantity sold.
SELECT product_id , SUM(quantity) AS total_quantity FROM order_details GROUP BY product_id ORDER BY total_quantity DESC LIMIT 3;

-- 5. Count how many times a specific product has been sold using COUNT().
SELECT product_id ,COUNT(*) AS times_sold FROM order_details WHERE product_id = 201 GROUP BY product_id;
