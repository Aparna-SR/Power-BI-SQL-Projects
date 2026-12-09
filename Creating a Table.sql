---- Creating a Database

CREATE DATABASE project_db;

---- Using the Database

USE project_db;

---- Creating a Table

CREATE TABLE retail_transactions (
    order_id VARCHAR(50),
    order_date VARCHAR(30),
    region VARCHAR(50),
    category VARCHAR(100),
    product_name VARCHAR(255),
    quantity INT,
    sales DECIMAL(12, 2),
    discount DECIMAL(6, 4),
    profit DECIMAL(12, 2),
    shipping_cost DECIMAL(12, 2)
);

---- Importing the data through Wizard and Reading the data

SELECT * FROM retail_transactions;

----- Altering the table by adding a column 

ALTER TABLE retail_transactions 
ADD COLUMN order_date_clean DATE;

---- Updating the datatype of the column 

UPDATE retail_transactions
SET order_date_clean = STR_TO_DATE(order_date, '%m/%d/%Y')
WHERE order_date IS NOT NULL;