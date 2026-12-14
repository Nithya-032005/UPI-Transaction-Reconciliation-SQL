create database Payment_tracker;
use payment_tracker;
---------------------------------------------------------------------
 -- 1. SCHEMA CREATION & ALTERATIONS
---------------------------------------------------------------------
Create table banks (
    bank_id INT PRIMARY KEY,
    bank_name VARCHAR(50) NOT NULL
);

Create table customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    Customer_number Bigint not null,
    Address Varchar(80),
    city VARCHAR(50)
);

Alter table customers
Add column Pincode Varchar(10) After Address;

ALTER TABLE customers
ADD COLUMN Region_type VARCHAR(20) AFTER city;

Create table merchants (
    merchant_id INT PRIMARY KEY,
    merchant_name VARCHAR(50) NOT NULL,
    category VARCHAR(30)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    merchant_id INT NOT NULL,
    order_date DATE NOT NULL,
    payment_mode VARCHAR(20) NOT NULL, 
    order_amount DECIMAL(10, 2) NOT NULL CHECK (order_amount > 0),
    order_status VARCHAR(20) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (merchant_id) REFERENCES merchants(merchant_id)
);

Create table Upi_transactions(
Trans_id int primary key,
Trans_Date Date,
Trans_time Time,
Payment_mode Varchar(20),
Amount decimal(10,2) Check(Amount>0),
Trans_status Varchar(30),
Customer_id int,
Merchant_id int,
Foreign key (Customer_id) References Customers(Customer_id),
Foreign Key(Merchant_id) References Merchants(Merchant_id));

ALTER TABLE Upi_transactions
ADD COLUMN order_id INT AFTER Trans_id;

ALTER TABLE Upi_transactions
ADD COLUMN bank_id INT AFTER Order_id;

CREATE TABLE payment_failures (
    failure_id INT PRIMARY KEY,
    trans_id INT NOT NULL,
    failure_reason VARCHAR(100) NOT NULL,
    retry_count INT DEFAULT 0,
    logged_at DATETIME,
    FOREIGN KEY (trans_id) REFERENCES Upi_transactions(Trans_id)
);

CREATE TABLE returns_refunds (
    refund_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    trans_id INT NULL,
    return_reason VARCHAR(100),
    refund_amount DECIMAL(10, 2) NOT NULL CHECK (refund_amount >= 0),
    refund_status VARCHAR(20) NOT NULL, -- 'Pending', 'Processed', 'Failed'
    refund_date DATE NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (trans_id) REFERENCES Upi_transactions(Trans_id)
);
