# Write your MySQL query statement below
select distinct product_id,
year as first_year,
quantity,
price
from Sales as a
where ( product_id, year) in 
(
    select product_id,
    min(year)
    from sales as s
    group by product_id
);