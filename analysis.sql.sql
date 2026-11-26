-- CREATE DATABASE retail_db;
-- USE retail_db;
CREATE TABLE retail_sales (
Order_id VARCHAR(10) PRIMARY KEY,
Order_date DATE,
Customer_id VARCHAR(10),
Customer_segment VARCHAR(20),
Region VARCHAR(10),
City VARCHAR(20),
Category VARCHAR(20),
Product VARCHAR(30),
Quantity INT,
Unit_price DECIMAL(10,2),
Discount_pct DECIMAL(5,2),
Sales DECIMAL(12,2),
Cost DECIMAL(12,2),
Profit DECIMAL(12,2),
payment_mode      VARCHAR(20),
ship_mode         VARCHAR(20),
customer_rating   INT
);
select * from retail_sales;

select COUNT(*) from retail_sales;

-- to know total orders, total sales, total profit, profit margin percentage and average order value
select count(distinct order_id ) as total_orders ,
sum(sales) as total_sales,
sum(profit) as total_profit,
sum(profit)*100/sum(sales) as profit_margin_pct,
avg(sales) as average_order_value
from retail_sales;

-- for sales and profit by category
select category,
sum(sales) as total_sales,
sum(profit) as total_profit
from retail_sales
group by category
order by total_sales desc
limit 5;

-- profit margin by category
select category,
sum(profit)*100/sum(sales) as profit_margin
from retail_sales
group by category
order by profit_margin desc;

-- monthly sales trend
select date_format(order_date, '%Y-%m')as month,
sum(sales) as monthly_sales,
count(*) as orders
from retail_sales
group by date_format(order_date, '%Y-%m')
order by month;

-- yearly sales growth
select year(order_date) as yr,
SUM(sales) as total_sales,
lag(SUM(sales)) over (order by year(order_date)) as prev_sales,
((SUM(sales) - lag(SUM(sales)) over (order by year(order_date))) * 100.0)/ lag(SUM(sales)) over (order by year(order_date)) as growth_pct
from retail_sales
group by year(order_date)
order by yr;

-- sales by region with percentage share
select region,
sum(sales) as total_sales,
sum(sales)*100/ sum(sum(sales)) over() as share_pct
from retail_sales
group by region
order by total_sales desc;

-- top 10 customer by total sales
select customer_id,
count(*) as orders,
sum(sales) as total_spent
from retail_sales
group by customer_id
order by total_spent desc
limit 10;

-- top 10 profitable products
select product,category,
sum(profit) as total_profit,
sum(quantity) as sold_units
from retail_sales
group by product,category
order by total_profit desc
limit 10;


-- effect of discount on profit
select discount_pct,
count(*) as orders,
sum(profit)*100 / sum(sales) as profit_margin
from retail_sales
group by discount_pct
order by discount_pct;

-- best selling category in region
select region, category, total_sales
from (select region, category,
sum(sales) as total_sales,
rank() over(partition by region order by sum(sales) desc) as rnk
from retail_sales
group by region, category)ranked
where rnk = 1;

--  total loss making orders
select count(*) as loss_orders,
sum(profit) as total_loss
from retail_sales
where profit < 0;