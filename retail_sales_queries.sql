--Testing table visibility
SELECT *
FROM retail_sales_data
LIMIT 10;

--Comfirm number of records/rows
SELECT COUNT(*)
FROM retail_sales_data;

--Finding th overall business performance
SELECT
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_units_sold,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(cost), 2) AS total_cost,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(sales), 2) AS average_order_value
FROM retail_sales_data;

--Product categories that generated/have the most revenue
SELECT
    category,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS units_sold
FROM retail_sales_data
GROUP BY category
ORDER BY total_revenue DESC;

--Best performing product
SELECT
    product_name,
    SUM(quantity) AS total_units_sold,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit
FROM retail_sales_data
GROUP BY product_name
ORDER BY total_revenue DESC;

--Region that appear to have highest sales
SELECT
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(*) AS total_orders
FROM retail_sales_data
GROUP BY region
ORDER BY total_sales DESC;

--City that have the most revenue
SELECT
    city,
    region,
    ROUND(SUM(sales), 2) AS total_revenue
FROM retail_sales_data
GROUP BY city, region
ORDER BY total_revenue DESC
LIMIT 10;

--Sales channel that perform  better
SELECT
    sales_channel,
    COUNT(*) AS total_orders,
    SUM(quantity) AS units_sold,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit
FROM retail_sales_data
GROUP BY sales_channel
ORDER BY total_revenue DESC;

--Most popular payment method
SELECT
    payment_method,
    COUNT(*) AS number_of_orders,
    ROUND(SUM(sales), 2) AS total_revenue
FROM retail_sales_data
GROUP BY payment_method
ORDER BY number_of_orders DESC;

--Highest spending customers
SELECT
    customer_id,
    customer_name,
    COUNT(*) AS total_orders,
    ROUND(SUM(sales), 2) AS total_spending
FROM retail_sales_data
GROUP BY customer_id, customer_name
ORDER BY total_spending DESC
LIMIT 10;

--Relationship between discounts and profitability
SELECT
    discount,
    COUNT(*) AS total_orders,
    ROUND(AVG(sales), 2) AS average_sales,
    ROUND(AVG(profit), 2) AS average_profit,
    ROUND(SUM(profit), 2) AS total_profit
FROM retail_sales_data
GROUP BY discount
ORDER BY discount;

--Products with lowest profit
SELECT
    product_name,
    category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM retail_sales_data
GROUP BY product_name, category
ORDER BY total_profit ASC
LIMIT 10;

--Profit margin for each category
SELECT
    category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / NULLIF(SUM(sales), 0)) * 100, 2) AS profit_margin_percentage
FROM retail_sales_data
GROUP BY category
ORDER BY profit_margin_percentage DESC;


