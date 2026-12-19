SET SEARCH_PATH TO analytics;

CREATE VIEW  product_promotion_summary AS 
SELECT c.product_id,p.department,p.brand,COUNT(*) AS total_promotions,ROUND(100.0 * COUNT(*)/NULLIF(COUNT(COUNT(*)) OVER(),0),2) AS pcnt
FROM star.fct_causal_data c JOIN star.dim_product p
	ON(c.product_id = p.product_id)
GROUP BY c.product_id,p.department,p.brand
ORDER BY total_promotions DESC;

SELECT * FROM product_promotion_summary;
