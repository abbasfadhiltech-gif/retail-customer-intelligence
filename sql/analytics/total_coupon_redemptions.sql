SET SEARCH_PATH TO analytics;
CREATE VIEW top_coupon_redemptions AS
SELECT coupon_upc,COUNT(*) AS total_redemptions
FROM star.fct_coupon_redempt
GROUP BY coupon_upc;

SELECT * FROM top_coupon_redemptions
ORDER BY total_redemptions DESC
LIMIT 10;