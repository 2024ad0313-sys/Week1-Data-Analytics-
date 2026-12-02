USE week2_sales_project;

SELECT * 
FROM `sql_sales_dataset_200_rows - sheet1`
LIMIT 10;
SELECT COUNT(*)
FROM `sql_sales_dataset_200_rows - sheet1`;
SELECT SUM(total_price) AS Total_Sales
FROM `sql_sales_dataset_200_rows - sheet1`;
SELECT SUM(quantity) AS Total_Quantity
FROM `sql_sales_dataset_200_rows - sheet1`;
SELECT 
    category,
    SUM(total_price) AS Total_Sales
FROM `sql_sales_dataset_200_rows - sheet1`
GROUP BY category
ORDER BY Total_Sales DESC;
SELECT
    region,
    SUM(total_price) AS Total_Sales
FROM `sql_sales_dataset_200_rows - sheet1`
GROUP BY region
ORDER BY Total_Sales DESC;
SELECT
    payment_method,
    COUNT(*) AS Total_Orders,
    SUM(total_price) AS Total_Sales
FROM `sql_sales_dataset_200_rows - sheet1`
GROUP BY payment_method
ORDER BY Total_Sales DESC;
SELECT
    MONTH(order_date) AS Sales_Month,
    SUM(total_price) AS Monthly_Sales
FROM `sql_sales_dataset_200_rows - sheet1`
GROUP BY MONTH(order_date)
ORDER BY Sales_Month;
SELECT
    product_name,
    SUM(quantity) AS Total_Quantity,
    SUM(total_price) AS Total_Sales
FROM `sql_sales_dataset_200_rows - sheet1`
GROUP BY product_name
ORDER BY Total_Sales DESC
LIMIT 10;
SELECT
    customer_name,
    COUNT(*) AS Total_Orders,
    SUM(total_price) AS Total_Sales
FROM `sql_sales_dataset_200_rows - sheet1`
GROUP BY customer_name
ORDER BY Total_Sales DESC
LIMIT 10;
SELECT
    AVG(total_price) AS Average_Sales,
    AVG(quantity) AS Average_Quantity
FROM `sql_sales_dataset_200_rows - sheet1`;
SELECT
    AVG(total_price) AS Average_Sales,
    AVG(quantity) AS Average_Quantity
FROM `sql_sales_dataset_200_rows - sheet1`;

SELECT
    product_name,
    SUM(quantity) AS Total_Quantity,
    SUM(total_price) AS Total_Sales
FROM `sql_sales_dataset_200_rows - sheet1`
GROUP BY product_name
ORDER BY Total_Quantity DESC;


SELECT
    category,
    SUM(total_price) AS Total_Sales
FROM `sql_sales_dataset_200_rows - sheet1`
GROUP BY category
ORDER BY Total_Sales DESC
LIMIT 1;
SELECT
    region,
    SUM(total_price) AS Total_Sales
FROM `sql_sales_dataset_200_rows - sheet1`
GROUP BY region
ORDER BY Total_Sales DESC
LIMIT 1;
SELECT
    product_name,
    SUM(quantity) AS Total_Quantity
FROM `sql_sales_dataset_200_rows - sheet1`
GROUP BY product_name
ORDER BY Total_Quantity DESC
LIMIT 1;
SELECT
    customer_name,
    COUNT(*) AS Total_Orders,
    SUM(total_price) AS Total_Sales
FROM `sql_sales_dataset_200_rows - sheet1`
GROUP BY customer_name
ORDER BY Total_Orders DESC
LIMIT 1;
SELECT
    COUNT(*) AS Total_Orders,
    SUM(quantity) AS Total_Quantity,
    SUM(total_price) AS Total_Sales,
    AVG(total_price) AS Average_Sales
FROM `sql_sales_dataset_200_rows - sheet1`;