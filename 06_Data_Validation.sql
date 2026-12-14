---------------------------------------------------------------------
-- 6.DATA VALIDATION & RECONCILIATION CHECKS 
---------------------------------------------------------------------
---------------------------------------------
-- 6.1 Invalid transaction status
---------------------------------------------
Select * from upi_transactions
Where Trans_status is null or  Trans_status not in ('Success','Pending','Failed');

----------------------------------------------
-- 6.2 Invalid transaction amount
----------------------------------------------
SELECT * from upi_transactions
WHERE Amount <= 0;

------------------------------------------------
-- 6.3 UPI transactions without matching orders
------------------------------------------------
SELECT u.Trans_id, u.order_id
FROM upi_transactions u
LEFT JOIN orders o
ON u.order_id = o.order_id
WHERE o.order_id IS NULL;

-----------------------------------------------------
-- 6.4 Invalid bank references
-----------------------------------------------------
Select upi_transactions.Trans_id, upi_transactions.bank_id
from upi_transactions
left join banks
on upi_transactions.bank_id = banks.bank_id
where banks.bank_id is null and upi_transactions.bank_id is not null;

-------------------------------------------------------
-- 6.5 Missing transaction date & time
-------------------------------------------------------
Select * from upi_transactions
where Trans_time is null OR Trans_date is null;

-------------------------------------------------------
-- 6.6 Order amount vs UPI transaction amount
-------------------------------------------------------
Select  o.order_id,o.order_amount As Order_Amount,U.Amount As upi_amount
from orders o
inner join upi_transactions u
ON o.order_id = u.order_id
WHERE o.order_amount <> u.Amount;

-------------------------------------------------------
-- 6.7 Customer ID mismatch
-------------------------------------------------------
SELECT u.Trans_id,u.order_id,u.Customer_id AS upi_customer_id,o.customer_id AS order_customer_id
FROM upi_transactions u
LEFT JOIN orders o
ON u.order_id = o.order_id
WHERE u.Customer_id <> o.customer_id
OR (u.Customer_id IS NULL AND o.customer_id IS NOT NULL)
oR (u.Customer_id IS NOT NULL AND o.customer_id IS NULL);

---------------------------------------------------------
-- 6.8 Merchant ID mismatch
---------------------------------------------------------
Select u.trans_id,u.Merchant_id As Upi_Merchant,O.Merchant_id As Order_Merchant
from orders o
left join upi_transactions u
on u.order_id = O.order_id
where U.merchant_id <> O.Merchant_id;

-----------------------------------------------------------
-- 6.9 UPI orders without transactions
-----------------------------------------------------------
Select o.order_id AS Order_Confirm,O.Payment_mode  AS Pay,o.order_amount AS Order_Amount, u.trans_id AS Trans_Made
from orders o
left join upi_transactions u
on o.order_id = u.order_id
where O.payment_mode = 'UPI'  and u.trans_Id is null;

---------------------------------------------------------
-- 6.10 COD orders with UPI transactions
---------------------------------------------------------
Select o.Order_id AS Order_Made,u.Trans_id,o.Payment_mode AS Pay
from orders o
left join upi_transactions u
on o.order_id=u.order_id
where o.payment_mode = 'COD' and u.trans_Id is not  null ;

--------------------------------------------------------------
-- 6.11 Failed transactions without failure records
--------------------------------------------------------------
Select u.trans_id,u.order_id,u.amount,u.trans_status,f.failure_id
from upi_transactions u
left join payment_failures f
On u.trans_id = f.trans_id
where u.trans_status = 'Failed' and f.failure_id is null ;

--------------------------------------------------------------
-- 6.12 Failed transactions without failure records
--------------------------------------------------------------
SELECT f.failure_id,f.trans_id,u.order_id,u.trans_status,u.amount
from payment_failures f
Left join upi_transactions u
on f.trans_id = u.trans_id
where u.trans_status <> 'Failed'or u.trans_status IS NULL;

--------------------------------------------------------------
-- 6.13 Refund amount exceeding order amount
--------------------------------------------------------------
Select r.refund_id,o.order_id,o.order_amount,r.refund_amount
from returns_refunds r
join orders o
on r.order_id = o.order_id
Where r.refund_amount > o.order_amount;

--- by using subquery ---

SELECT *
FROM returns_refunds
WHERE refund_amount >
(
    SELECT orders.order_amount
    FROM orders
    WHERE orders.order_id = returns_refunds.order_id
);

--------------------------------------------------------------
-- 6.14 Refund status and date validation
--------------------------------------------------------------
select refund_id,order_id,refund_status,refund_date
from returns_refunds
where refund_status = 'Processed' and refund_date is null;

select refund_id,order_id,refund_status,refund_date
from returns_refunds
where refund_status = 'pending' and refund_date is null;
--------------------------------------------------------------
-- 6.15 Refund order ID validation
--------------------------------------------------------------
select r.refund_id,refund_status,refund_date,o.order_id
from returns_refunds r
left join orders o
on r.order_id=o.order_id
Where r.order_id IS NOT NULL and o.order_id IS NOT NULL and R.order_id <> O.order_id;

--------------------------------------------------------------
-- 6.16 Refund transaction ID vs order ID mismatch
--------------------------------------------------------------
Select r.refund_id,r.refund_status,r.refund_date,r.trans_id,r.order_id AS refund_order_id,u.order_id AS txn_order_id
from returns_refunds r
left join upi_transactions u
on r.trans_id = u.trans_id
where r.order_id is not null and u.order_id is not null
AND r.order_id <> u.order_id;
