create database sale_data;
use sales_data;
show tables;


-- all data from the table
select * from sales_data;

-- Total Revenue(Sales amount)
select sum(sales_amount) as total_revenue
from sales_data;

-- total products
select count(*) as product_count
from sales_data; 
 
-- Total quantity sold 
select sum(quantity_sold) from sales_data;

-- Total Sales Record
select count(*) from sales_data;

-- average sales_amount per product
select sum(sales_amount)/count(Product_ID)
as avg_sales_amount from sales_data;

-- average qty sold
select avg(quantity_sold) as avg_qty_sold from sales_data;

-- daily trend of sale
select dayname(sale_date) as sale_day,
sum(Sales_Amount) as Total_sale
from sales_data
group by dayname(sale_date);

-- Monthly Trend of sales
select month(sale_date) as sale_month,
sum(Sales_Amount) as total_sale
from sales_data
group by month(sale_date);

-- Total sale by Product_category
select product_category, sum(sales_amount) as total_sale
from sales_data
group by Product_Category;

-- Percentage of sales by product category
select product_category, sum(sales_amount) as total_sale,
sum(sales_amount)*100/
(select sum(sales_amount) from sales_data) as sales_percentage
from sales_data
group by Product_Category;

-- Total sales by region
select region, sum(sales_amount) as total_sale
from sales_data
group by region;

-- Percentage of sales by region
select region, sum(sales_amount) as total_sale,
sum(sales_amount)*100/
(select sum(sales_amount) from sales_data)
from sales_data
group by region;

-- Total sales by sales channel
select sales_channel, sum(sales_amount) as total_sale
from sales_data
group by sales_channel;

-- Total sales by customer type
select customer_type, sum(sales_amount) as total_sale
from sales_data
group by customer_type;

-- Top product categories by sales
select product_category, sum(sales_amount) as total_sale
from sales_data
group by Product_Category
order by sum(Sales_Amount) desc
limit 1;

-- Bottom product categories by sales
select product_category, sum(sales_amount) as total_sale
from sales_data
group by Product_Category
order by sum(Sales_Amount)
limit 1;

-- Total profit generated
select sum((unit_price-unit_cost)*
quantity_sold) as total_profit
from sales_data;

-- Profit margin for each product category
select product_category, sum((unit_price-unit_cost)*
quantity_sold),
sum((unit_price-unit_cost)*
quantity_sold)*100/sum(sales_amount) as profit_margin
from sales_data
group by product_category;

-- Region generating losses
select region, sum((unit_price-unit_cost)*quantity_sold)
as profit,
case when sum((unit_price-unit_cost)*quantity_sold)<0
then 'Loss'
else 'Profit' end as status
from sales_data
group by region;

-- Discount impact on sales and profit
select case 
when discount=0 then 'No Discount'
else 'Discount Applied'
end as discount_type,
sum(sales_amount) as total_sales,
sum((unit_price-unit_cost) * quantity_sold) as total_profit
from sales_data
group by 
case 
when discount=0 then 'No Discount'
else 'Discount Applied'
end;

-- Is there any seasonal pattern in sales across months?
select month(sale_date) as month,
sum(sales_amount) as total_sale
from sales_data
group by month(sale_date)
order by month;