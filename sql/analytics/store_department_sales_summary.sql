SET SEARCH_PATH TO analytics;


CREATE VIEW store_department_sales_summary  AS
SELECT 
t.store_id,
p.department,
SUM(t.quantity) AS total_quantity,
SUM(t.sales_value) AS total_sales,
COUNT(basket_id) AS total_transactions
FROM star.fct_transaction_data t JOIN star.dim_product p
	ON(t.product_id = p.product_id)
GROUP BY t.store_id,p.department;

SELECT * FROM store_department_sales_summary 
ORDER BY total_sales DESC;

