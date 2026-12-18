SET SEARCH_PATH TO analytics;


CREATE VIEW brand_type_sales_performance AS

WITH brand AS ( 
SELECT brand,total_sales,ROUND(total_sales * 100.0 /NULLIF(SUM(total_sales) OVER (), 0),2) AS pcnt
FROM(
SELECT p.brand,SUM(t.sales_value) AS total_sales
FROM star.fct_transaction_data t JOIN star.dim_product p
	ON(t.product_id = p.product_id)

GROUP BY p.brand
)x
)
SELECT brand,total_sales,pcnt
FROM brand


SELECT * FROM brand_type_sales_performance;



