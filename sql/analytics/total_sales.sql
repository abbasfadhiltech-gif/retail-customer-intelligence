SET SEARCH_PATH TO analytics;


CREATE VIEW total_sales AS
SELECT TO_CHAR(SUM(sales_value),'FM999,999,999,999') AS total_sales 
FROM star.fct_transaction_data;


SELECT * FROM total_sales;