---------------------------------------------------------------------
-- 3. DATA QUALITY 
---------------------------------------------------------------------
-----------------------------------------
-- 3.1 DATABASE TABLE INSPECTION---
-----------------------------------------
show tables;
------------------------------------------
-- 3.2 RECORD COUNTS
------------------------------------------
select 'banks' As Table_name,Count(*) As Total_Record From Banks
Union All
Select 'customers',Count(*) from Customers 
union all
Select 'merchants',Count(*) from Merchants
union all
Select'orders',Count(*) from Orders
union all
Select'payment_failures',Count(*)from Payment_failures
union all
Select 'returns_refunds',Count(*) from returns_refunds
union all
Select'upi_transactions',Count(*)from upi_transactions;
----------------------------------------------------------
-- 3.3 TABLE DATA & STRUCTURE INSPECTION
----------------------------------------------------------
Select* from Banks;
Desc Banks; 

SELECT * FROM customers;
Desc Customers;

Select*from Merchants;
Desc Merchants;

select*from Merchants 
Where Category is null;

Select*from orders;
Desc Orders; 

---------------------------------------------------------------------
-- 4.NULL CHECKS
---------------------------------------------------------------------

Select*from payment_failures;
Desc Payment_failures ; --- it has null--

Select*from Payment_failures
Where retry_count is null OR logged_at is null;

Select*from Returns_refunds;
Desc Returns_refunds; --- it has null---

Select*from Returns_refunds
Where trans_id is null OR return_reason is null;

Select Sum(trans_id is null) As trans_null,
sum(return_reason is null) As return_null from Returns_refunds;

Select * from Upi_transactions; 
Desc Upi_transactions; -- it has null---

Select*from Upi_transactions
Where order_id is null OR bank_id is null OR Trans_Date is null Or Trans_time is null or Payment_mode is null or Amount is null or Trans_status is null or customer_id is null or Merchant_id is null;

SELECT 
SUM(customer_id IS NULL) AS Customer_ID_Null,
SUM(customer_name IS NULL) AS Name_Null,
SUM(Customer_number IS NULL) AS Number_Null,
SUM(Address IS NULL) AS Address_Null
FROM customers;

select*from Merchants
where merchant_id is null;

Select Sum(merchant_id is null) As id_null,
sum(merchant_name is null) As Name_null,
Sum(category is null) As Category_null
from merchants;

Select Sum(order_id is null) AS id_null,
sum(order_date is null) As date_null,
sum(payment_mode is null) As PAy_null,
sum(order_status is null) As status_null from orders;

SELECT SUM(CASE WHEN return_reason IS NULL THEN 1 ELSE 0 END) AS null_count
FROM Returns_refunds;

---------------------------------------------------------------------
-- 5. DUPLICATE CHECKS
---------------------------------------------------------------------

Select bank_id,bank_name, count(*) As Duplicate_Record
 from banks
 Group by bank_id,bank_name
 Having count(*) > 1;
 
With customer_Duplicates As(
select * ,
Row_number() over(  PARTITION BY customer_name,Customer_number,Address,Pincode,city,Region_type ORDER BY customer_id) As RN
from customers
)
select * from customer_Duplicates
Where RN >1;

SELECT merchant_name,category,COUNT(*) AS Merchants_count
FROM merchants
GROUP BY merchant_name,category
HAVING COUNT(*) > 1;

WITH duplicate_orders AS(
SELECT *,
ROW_NUMBER() OVER(PARTITION BY customer_id,merchant_id,order_date,order_amount,payment_mode,order_status
ORDER BY order_id) AS rn
FROM orders
)
SELECT * FROM duplicate_orders
WHERE rn > 1;

WITH duplicate_upi_transactions AS(
SELECT *,ROW_NUMBER() OVER( PARTITION BY order_id,bank_id,Trans_Date,Trans_time,Payment_mode,Amount, Trans_status,Customer_id,Merchant_id
ORDER BY Trans_id ) AS rn
FROM upi_transactions
)
SELECT * FROM duplicate_upi_transactions
WHERE rn > 1;

WITH Duplicate_Failures AS(
 SELECT *,ROW_NUMBER() OVER( PARTITION BY trans_id, retry_count,logged_at
ORDER BY failure_id) AS RN
FROM payment_failures
)
SELECT * FROM Duplicate_Failures
WHERE RN > 1;

WITH Duplicate_Refunds AS( 
SELECT *,ROW_NUMBER() OVER ( PARTITION BY order_id,trans_id,return_reason,refund_amount, refund_status, refund_date
 ORDER BY refund_id) AS RN
FROM returns_refunds
)
SELECT * FROM Duplicate_Refunds
WHERE RN > 1;
