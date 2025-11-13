CREATE DATABASE SALES_PRODUCTS;
USE SALES_PRODUCTS;

# creating the sales table and inserting the values. 
CREATE TABLE Sales( sale_id INT PRIMARY KEY,
   product_id INT,
   quantity_sold INT,
   sale_date DATE,
   total_price DECIMAL(10, 2)
);
INSERT INTO Sales (sale_id, product_id, quantity_sold, sale_date, total_price) 
VALUES
(1, 101, 5, '2024-01-01', 2500.00),
(2, 102, 3, '2024-01-02', 900.00),
(3, 103, 2, '2024-01-02', 60.00),
(4, 104, 4, '2024-01-03', 80.00),
(5, 105, 6, '2024-01-03', 90.00);
#Creating the products table and inserting the values. 

create table Products(product_id INT PRIMARY KEY,
   product_name VARCHAR(100),
   category VARCHAR(50),
   unit_price DECIMAL(10, 2)
);
Insert into Products(product_id,product_name,category,unit_price)
VALUES
(101, 'Laptop', 'Electronics', 500.00),
(102, 'Smartphone', 'Electronics', 300.00),
(103, 'Headphones', 'Electronics', 30.00),
(104, 'Keyboard', 'Electronics', 20.00),
(105, 'Mouse', 'Electronics', 15.00);
select*from Sales;
select*from Products;
SELECT product_name,unit_price from Products;
select sale_id,sale_date from Sales;
select product_id,total_price as "Total Price" from Sales where total_price>100;
# Filter the Products table to show only products in the 'Electronics' category.
select product_name,category as "product category" from Products where category = "Electronics";

#Retrieve the sale_id and total_price from the Sales table for sales made on January 3, 2024.
select sale_id,sale_date,total_price as "TOTAL PRICE" from Sales where sale_date="2024-01-03";

#Retrieve the product_id and product_name from the Products table for products with a unit_price greater than $100.
select*from Products;
select product_id,product_name,unit_price as "UNIT PRICE" from Products where unit_price>100;

# Calculate the total revenue generated from all sales in the Sales table.
select sum(total_price) as "TOTAL REVENUE" from Sales;
select avg(unit_price) as "AVERAGE UNIT PRICE" from Products;
# Calculate the total quantity_sold from the Sales table.
select sum(quantity_sold) AS "Total Quantity Sold" from Sales;
select avg(quantity_sold) AS "Average Quantity Sold" from Sales;

#Retrieve the sale_id, product_id, and total_price from the Sales table for sales with a quantity_sold greater than 4.
select *from Sales;
select sale_id,product_id,total_price,quantity_sold from Sales where quantity_sold>4;

#Retrieve the product_name and unit_price from the Products table, ordering the results by unit_price in descending order.

select*from Products;
Select product_name,unit_price from Products order by unit_price ASC;
#Retrieve the total_price of all sales, rounding the values to two decimal places.
Select sum(round(total_price,6)) AS "ROUNDED TOTAL PRICE" from Sales ;
#Calculate the average total_price of sales in the Sales table.
select *from sales;
select avg(total_price) as "Average Total Price" from Sales;
SELECT 
    sale_id, 
    DATE_FORMAT(sale_date, '%Y-%D-%M') AS formatted_sale_date
FROM Sales;
# Calculate the total revenue generated from sales of products in the 'Electronics' category.

SELECT 
    SUM(s.revenue) AS total_revenue
FROM Sales s
JOIN Products p ON s.product_id = p.product_id
WHERE p.category = 'Electronics';
