SET SEARCH_PATH TO analytics;


CREATE VIEW top_brand_sales_by_department AS


WITH top_brand AS(

SELECT brand,department,
total_sales,
DENSE_RANK() OVER(PARTITION BY department ORDER BY total_sales DESC) AS rnk
FROM(
SELECT p.brand,p.department,SUM(t.sales_value) AS total_sales
FROM star.fct_transaction_data t JOIN star.dim_product p
	ON(t.product_id = p.product_id)
GROUP BY p.brand,p.department
)x
)

SELECT brand,department,total_sales
FROM top_brand 
WHERE rnk = 1;

SELECT * FROM top_brand_sales_by_department
ORDER BY 3 DESC;