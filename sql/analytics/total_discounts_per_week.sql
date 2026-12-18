SET SEARCH_PATH TO analytics;


CREATE VIEW total_discounts_per_week AS
SELECT
 week_number,
 SUM(sales_value) AS total_sales,
-SUM(retial_disc + coupon_disc + coupon_match_disc) AS total_discount,
ROUND(100.0 * -SUM(retial_disc + coupon_disc + coupon_match_disc)/NULLIF(SUM(sales_value),0),2) AS pcnt
FROM star.fct_transaction_data
GROUP BY week_number;


SELECT * FROM total_discounts_per_week;