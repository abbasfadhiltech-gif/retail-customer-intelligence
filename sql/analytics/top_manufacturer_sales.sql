SET SEARCH_PATH TO analytics;


CREATE VIEW  top_manufacturer_sales AS 
SELECT p.manufacturer,SUM(t.sales_value) AS total_sales
FROM star.fct_transaction_data t JOIN star.dim_product p
	ON(t.product_id = p.product_id)
GROUP BY p.manufacturer;

SELECT * FROM top_manufacturer_sales
ORDER BY 2 DESC
LIMIT 10;