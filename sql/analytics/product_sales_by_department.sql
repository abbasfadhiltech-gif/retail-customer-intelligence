SET SEARCH_PATH TO analytics;

CREATE VIEW top_product_sales_by_department AS
WITH top_product AS(
SELECT 
product_id,
department,
total_sales,
DENSE_RANK() OVER(PARTITION BY department ORDER BY total_sales DESC) AS rnk 
FROM(
SELECT p.product_id,p.department,SUM(t.sales_value) AS total_sales
FROM star.fct_transaction_data t JOIN star.dim_product p
	ON(t.product_id = p.product_id)

GROUP BY p.department,p.product_id
)x
)

SELECT product_id,department,total_sales
FROM top_product 
WHERE rnk = 1;

SELECT * FROM top_product_sales_by_department 
ORDER BY 3 DESC;