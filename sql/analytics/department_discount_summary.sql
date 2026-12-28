SET SEARCH_PATH TO analytics;


CREATE VIEW department_discount_summary AS 
SELECT p.department,SUM(t.sales_value) AS total_sales,-SUM(t.retail_disc + t.coupon_disc + t.coupon_match_disc) AS total_discount,
ROUND(100.0 * -SUM(t.retail_disc + t.coupon_disc +t.coupon_match_disc)/NULLIF(SUM(t.sales_value),0),2) AS pcnt
FROM star.fct_transaction_data t JOIN star.dim_product p
	ON(t.product_id = p.product_id)
GROUP BY p.department;

SELECT * FROM department_discount_summary
ORDER BY total_discount DESC;