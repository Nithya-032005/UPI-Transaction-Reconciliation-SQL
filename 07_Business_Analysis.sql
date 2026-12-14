-- 7. BUSINESS ANALYSIS
--------------------------------------------------------------

--------------------------------------------------
-- 7.1 Transaction Performance Analysis
---------------------------------------------------

----------------------------------------------
-- 7.1.1 Transaction status distribution
-----------------------------------------------
select count(Trans_id) As C_Trans, Sum(Amount) as Total_amount,Trans_status,
Round(
COUNT(Trans_id) * 100.0 /
(SELECT COUNT(Trans_id)
 FROM upi_transactions), 2)AS Status_Percentage
from upi_transactions
Group by Trans_status;

-------------------------------------------------
-- 7.1.2 Recovered revenue analysis
--------------------------------------------------
SELECT order_id,
COUNT(CASE WHEN Trans_status = 'Failed' THEN 1 END) AS Failed_Count,
COUNT(CASE WHEN Trans_status = 'Success' THEN 1 END) AS Success_Count,
SUM(CASE WHEN Trans_status = 'Success' THEN Amount ELSE 0 END) AS Recovered_Revenue
FROM upi_transactions
GROUP BY order_id
HAVING COUNT(CASE WHEN Trans_status = 'Failed' THEN 1 END) > 0 AND
COUNT(CASE WHEN Trans_status = 'Success' THEN 1 END) > 0;

----------------------------------------------------
-- 7.1.3 Recovered revenue using self join
-----------------------------------------------------  
SELECT f.order_id,
COUNT(DISTINCT f.trans_id) AS failed_count,
COUNT(DISTINCT s.trans_id) AS success_count,
SUM(DISTINCT s.Amount) AS recovered_revenue
FROM upi_transactions f
JOIN upi_transactions s
ON f.order_id = s.order_id
WHERE f.Trans_status = 'Failed' AND s.Trans_status = 'Success'
GROUP BY f.order_id;

-------------------------------------------------------
-- 7.1.4 Unrecovered payment analysis
-------------------------------------------------------
select order_id,
count(case when Trans_status = 'Failed' THEN 1 end) as Unsuccessful_Payment,
count(case when Trans_status = 'Pending' THEN 1 end) as Pending_Payment,
Sum(case when Trans_status = 'Failed' THEN Amount else 0 End ) As F_Amount,
sum(case when Trans_status = 'pending' THEN Amount Else 0 End ) As P_payment
from upi_transactions
Group by order_id
Having 
COUNT(CASE WHEN Trans_status = 'Failed' THEN 1 END) > 0 and
COUNT(CASE WHEN Trans_status = 'Success' THEN 1 END) = 0
AND COUNT(CASE WHEN Trans_status = 'Pending' THEN 1 END) = 0;
--------------------------------------------------------------
-- 7.2 Bank & UPI Application Performance
-----------------------------------------------------------------
--------------------------------------------------
-- 7.2.1 Bank-wise transaction success rate (CTE)
--------------------------------------------------
-- METHOD 1: USING CTE--

WITH high_success_rate as(
Select b.bank_name,count(u.Trans_id) As Total_Transactions,
COUNT(Case when Trans_status = 'failed' Then 1 end)  As Failed_transactions,
COUNT(CASE WHEN Trans_status = 'Success' THEN 1 END) As successful_transactions,
COUNT(CASE WHEN Trans_status = 'Pending' THEN 1 END)  As Pending_transactions,
Round( count(case when Trans_status = 'Success' THEN 1.0 END ) / count(u.Trans_id) * 100.0,2 )As Success_Rate
from upi_transactions u
left join  banks b
on b.bank_id=u.bank_id
GROUP BY b.bank_name)
select *,
rank() over(order by Success_Rate DESC) As Bank_rank
from high_success_rate;

-------------------------------------------------------
-- 7.2.2 Bank performance using subquery
-------------------------------------------------------
select *,
rank() over(order by Success_Rate DESC) As Bank_Rank
from(Select b.bank_name,count(u.Trans_id) As Total_Transactions,
COUNT(Case when Trans_status = 'failed' Then 1 end)  As Failed_transactions,
COUNT(CASE WHEN Trans_status = 'Success' THEN 1 END) As successful_transactions,
COUNT(CASE WHEN Trans_status = 'Pending' THEN 1 END)  As Pending_transactions,
Round( count(case when Trans_status = 'Success' THEN 1 END ) / count(Trans_id) * 100.0,2 )As Success_Rate
from upi_transactions u
left join  banks b
on b.bank_id=u.bank_id
GROUP BY b.bank_name) as bank_performance;

---------------------------------------------------------
-- 7.2.3 UPI application performance
---------------------------------------------------------
select *,
rank() over(order by Success_Rate DESC) As App_Rank
from(Select Payment_mode,count(Trans_id) As Total_Transactions,
COUNT(Case when Trans_status = 'failed' Then 1 end)  As Failed_transactions,
COUNT(CASE WHEN Trans_status = 'Success' THEN 1 END) As successful_transactions,
COUNT(CASE WHEN Trans_status = 'Pending' THEN 1 END)  As Pending_transactions,
Round( count(case when Trans_status = 'Success' THEN 1 END ) / count(Trans_id) * 100.0,2 )As Success_Rate
from upi_transactions 
GROUP BY Payment_mode) as App_performance;

------------------------------------------------------------
-- 7.2.4 UPI application performance - handling NULL values
------------------------------------------------------------
-- to remove null use collase ---
select *,
rank() over(order by Success_Rate DESC) As App_Rank
from(Select coalesce (Payment_mode,'unknown') As Payment_mode,count(Trans_id) As Total_Transactions,
COUNT(Case when Trans_status = 'failed' Then 1 end)  As Failed_transactions,
COUNT(CASE WHEN Trans_status = 'Success' THEN 1 END) As successful_transactions,
COUNT(CASE WHEN Trans_status = 'Pending' THEN 1 END)  As Pending_transactions,
Round( count(case when Trans_status = 'Success' THEN 1 END ) / count(Trans_id) * 100.0,2 )As Success_Rate
from upi_transactions 
GROUP BY coalesce (Payment_mode,'unknown')) as App_performance;

--------------------------------------------------
-- 7.2.5 UPI application ranking using CTE
---------------------------------------------------
WITH high_success_rate as(
Select coalesce(Payment_mode,'unknown') As Payment_mode ,count(Trans_id) As Total_Transactions,
COUNT(Case when Trans_status = 'failed' Then 1 end)  As Failed_transactions,
COUNT(CASE WHEN Trans_status = 'Success' THEN 1 END) As successful_transactions,
COUNT(CASE WHEN Trans_status = 'Pending' THEN 1 END)  As Pending_transactions,
Round( count(case when Trans_status = 'Success' THEN 1.0 END ) / count(Trans_id) * 100.0,2 )As Success_Rate
from upi_transactions 
GROUP BY coalesce(Payment_mode,'unknown'))
select *,
rank() over(order by Success_Rate DESC) As App_rank
from high_success_rate;

-------------------------------------------------
-- 7.2.6 Payment retry & recovery analysis
--------------------------------------------------
Select order_id,count(trans_id) As Total_payment_attempts,
Sum(case when Trans_status = 'failed' Then 1 else 0 End)  AS Failed_attempts,
sum(case when Trans_status = 'success' then 1 else 0 end) As Successful_attemps,
Min(case when Trans_status = 'failed' Then Trans_time End) As First_failed_time,
Min(case when Trans_status = 'success' Then Trans_time End) As Success_time
from upi_transactions
group by order_id
Having Failed_attempts>0  and successful_attemps > 0
and First_failed_time <  Success_time;

----------------------------------------------------------
-- 7.3 Refund Analysis
-------------------------------------------------------------

-----------------------------------------------
-- 7.3.1 Refund status distribution & ranking
-----------------------------------------------
WITH Refund_Summary as(
    SELECT Refund_Status,
	COUNT(*) AS Total_Refunds
    FROM Returns_refunds
    GROUP BY Refund_Status
)
SELECT Refund_Status,Total_Refunds,
ROUND(Total_Refunds * 100.0 /SUM(Total_Refunds) OVER(), 2) AS Refund_Rate,
RANK() OVER(ORDER BY Total_Refunds DESC) AS Refund_Rank
FROM Refund_Summary
ORDER BY Refund_Rank;

--------------------------------------------------------
-- 7.3.2 Customer-wise refund analysis
---------------------------------------------------------
Select c.customer_id,count(r.refund_id) As Total_Refunds,
Sum(case when r.refund_status = 'processed' then 1 else 0 End) As Process_refunds,
Sum(case when r.refund_status = 'pending' then 1 else 0 End) As Pending_refunds,
sum(case when r.refund_status = 'Failed' then 1 else 0 End) As Failed_refunds
from customers c
join orders o
on c.customer_id = o.customer_id
join Returns_refunds r
on o.order_id = r.order_id
Group by c.customer_id
Having count(r.refund_id) > 1;

----------------------------------------------------------
-- 7.3.3 Region-wise refund analysis
----------------------------------------------------------
WITH Region_Refund as (
SELECT c.Region_type,COUNT(distinct c.customer_id) AS Total_Customers,
COUNT(distinct CASE when r.refund_id is not null  then c.customer_id END) as Customers_Requested_Refund,
COUNT(distinct r.refund_id) AS Total_Refund_Requests,
ROUND(COUNT(distinct CASE when r.refund_id is not null then c.customer_id END) * 100.0 /
COUNT(distinct c.customer_id), 2) as Refund_Customer_Rate
from customers c
left join orders o
on c.customer_id = o.customer_id
left join Returns_refunds r
on o.order_id = r.order_id
Group by c.Region_type
)
SELECT *,
RANK() OVER(order by Refund_Customer_Rate DESC) as Region_Rank
from Region_Refund
order by Region_Rank;

------------------------------------------------------------
-- 7.3.4 Merchant-wise refund analysis
------------------------------------------------------------
with Merchant_Analysis as (
select m.merchant_id,m.merchant_name,
count(distinct o.order_id) as Total_orders,
count(distinct r.refund_id) as Total_Refund_Requests,
coalesce(sum(r.Refund_amount), 0) as Refunds_Amount,
count(distinct case when r.refund_status = 'Processed'then r.refund_id end) as Process_Refunds,
count(distinct case when r.refund_status = 'Pending'then r.refund_id end) as Pending_Refunds,
count(distinct case when r.refund_status = 'Failed'then r.refund_id end) as Failed_Refunds
from Merchants m
left join orders o
on m.merchant_id = o.merchant_id
left join returns_refunds r
on r.order_id = o.order_id    
group by m.merchant_id,m.merchant_name),
Merchant_Rates as(
select *,round(Total_Refund_Requests * 100.0 /nullif(Total_orders, 0), 2) as Refund_Rate
from Merchant_Analysis)
select *,rank() over(order by Refund_Rate desc) as Merchant_Rank
from Merchant_Rates
order by Merchant_Rank;

------------------------------------------------------------
-- 7.3.5 Refund processing time analysis
------------------------------------------------------------
Select o.order_id,r.refund_id,r.refund_status,datediff(r.refund_date, o.order_date) as Processing_Days,
round(avg(datediff(r.refund_date, o.order_date))over(partition by r.refund_status), 2)as Avg_Refund_Days
from orders o
join returns_refunds r
on o.order_id = r.order_id;

------------------------------------------------------------
-- 7.3.6 Payment mode-wise refund analysis
------------------------------------------------------------
with Payment_Analysis as (
select u.Payment_mode,COALESCE(u.Payment_mode, 'Unknown') AS Trans_Payment_mode,
count(u.Trans_id) AS Total_transactions,count(r.refund_id) As Total_refund_request,
count(case when trans_status = 'Success' then u.trans_id end) as Successful_Transactions,
coalesce(sum(r.refund_amount), 0) As Total_Refund_Amount,
Round(count(r.refund_id) * 100.0 / nullif(count(case when u.trans_status = 'success' then u.trans_id end),0),2) As Refund_rate
from upi_transactions u
left join returns_refunds r
on u.Trans_id = r.trans_id
Group by u.Payment_mode)
select *,rank() over(order by Refund_rate desc) as Payment_Mode_Rank
from Payment_Analysis
order by Payment_Mode_Rank;

----------------------------------------------------------------------------------
-- 7.4 Payment Failure Analysis
----------------------------------------------------------------------

---------------------------------------------------------
-- 7.4.1 Failure reason analysis
---------------------------------------------------------
with Failure_Details as(
select distinct u.Trans_id,u.Amount,o.customer_id,pf.failure_reason
from upi_transactions u
join payment_failures pf
on u.Trans_id = pf.trans_id
join orders o
on u.order_id = o.order_id
where u.Trans_status = 'Failed'),
Failure_Analysis as(select failure_reason,
count(distinct Trans_id) as Total_Failed_Transactions,
coalesce(sum(Amount),0) as Total_Failed_Amount,
count(distinct customer_id) as Affected_Customers
from Failure_Details
group by failure_reason)
select *,round(Total_Failed_Transactions * 100.0 /nullif(sum(Total_Failed_Transactions) over(), 0), 2) as Failure_Percentage,
rank() over(order by Total_Failed_Transactions desc) as Failure_Rank
from Failure_Analysis
order by Failure_Rank;

------------------------------------------------------------
-- 7.4.2 Unrecovered payment analysis
------------------------------------------------------------
with Unrecovered_Payments as(
select order_id,
count(distinct Trans_id) as Total_Payment_Attempts,
sum(case when Trans_status = 'Failed' then 1 else 0 end) as Failed_Attempts,
sum(case when Trans_status = 'Success' then 1 else 0 end) as Successful_Attempts,
sum(case when Trans_status = 'Pending' then 1 else 0 end) as Pending_Attempts,
coalesce(sum(case when Trans_status = 'Failed' then coalesce(Amount, 0)else 0 end), 0) as Failed_Payment_Amount,
coalesce(sum(case when Trans_status in ('Failed', 'Pending') then coalesce(Amount, 0)else 0 end), 0) as Unsuccessful_Payment_Amount
from upi_transactions
group by order_id)
select *
from Unrecovered_Payments
where Failed_Attempts > 0
and Successful_Attempts = 0
order by Unsuccessful_Payment_Amount desc;
