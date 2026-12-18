SET SEARCH_PATH TO analytics;


CREATE VIEW avg_basket_value AS
SELECT ROUND(AVG(sales_value),2) AS avg_basket_value 
FROM(
SELECT basket_id,SUM(sales_value) AS sales_value
FROM star.fct_transaction_data
GROUP BY basket_id
ORDER BY 2 ASC
)x;


SELECT * FROM avg_basket_value;


