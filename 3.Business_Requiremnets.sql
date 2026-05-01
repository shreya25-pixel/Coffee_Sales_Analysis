---Business Requirements 
---A.Total Sale Analysis 
---1.Calculate the total sales for each respective month
select 
extract(month from transaction_date) as month,
sum(transaction_qty * unit_price::numeric ) as total_sales
from coffee
group by month



---2.Determine the month-on-month increase or decrease in sales 
with monthly_sales as
(
select 
extract(month from transaction_date) as Month,
sum(transaction_qty * unit_price::numeric) as total_sales
from coffee
group by Month
)
select
month,
total_sales,
--- new column to compare the previous month sales
lag(total_sales) over (order by month) as previous_month_sales,
---Difference column
total_sales - lag(total_sales) over (order by month) as differance,
case when total_sales > lag(total_sales) over (order by month) then 'Increase'
     else 'Decrease'
end as Comment	 
from monthly_sales




---3.Calculate the difference in sales between the selected month and the previous month 
with monthly_sales as
(
select 
extract(month from transaction_date) as Month,
sum(transaction_qty * unit_price::numeric ) as total_sales
from coffee
group by Month
)
select
Month,
total_sales,
lag(total_sales) over (order by month) as previous_month_sales,
total_sales -  lag(total_sales) over (order by month) as difference
from monthly_sales


---B.Total Order Analysis
---1.calculate the total number of orders in each respective month

select 
extract(month from transaction_date) as Month,
count(distinct transaction_id ) as total_order
from coffee
group by Month

---2.Determine the month-on-month increase or decrease in the number of order 

with total_orders as
(
select
extract(month from transaction_date) as Month,
count(distinct transaction_id) as total_order
from coffee
group by Month
)
select
Month,
total_order,
lag(total_order) over(order by  Month) as previous_month_order,
case when total_order > lag(total_order) over(order by  Month) then 'Increase'
     else 'Decrease'
end as Comment	 
from total_orders


---3.Calculate the difference in the number of ordrs between the selected month and the previous month 
with total_orders as
(
select 
extract(month from transaction_date) as Month,
count(distinct transaction_id) as total_order
from coffee
group by Month
)
select 
Month,
total_order,
lag(total_order) over(order by Month) as previous_month_sales,
total_order - lag(total_order) over(order by Month) as Difference
from total_orders


---c.Total quantity sold
---1. calculate the total quantity sold for each month 
select
extract(month from transaction_date) as Month,
sum (transaction_qty) as total_quantity
from coffee
group by Month


