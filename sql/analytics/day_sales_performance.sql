SET SEARCH_PATH TO analytics;


CREATE VIEW day_sales_performance AS
SELECT day,
SUM(sales_value) AS total_sales,
ROUND(100.0 * SUM(sales_value)/NULLIF(SUM(SUM(sales_value)) OVER(),0),2) AS pcnt
FROM star.fct_transaction_data
GROUP BY day;


SELECT * FROM day_sales_performance 
ORDER BY pcnt DESC;
