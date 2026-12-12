# Write your MySQL query statement below
select p.product_id, 
IFNULL(ROUND(SUM(price*units)/SUM(units),2),0)
as average_price
from Prices p
left join UnitsSold U
on p.Product_id = U.product_id
and purchase_date between start_date and end_date
group by p.product_id;