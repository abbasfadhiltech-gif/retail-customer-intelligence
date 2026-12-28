SET SEARCH_PATH TO row;

-- =============================================================================================
-- CHECKING DUBLICATES
-- ==============================================================================================


SELECT COUNT(*) AS dublicates
FROM(
SELECT COUNT(*) 
FROM row_coupon
GROUP BY coupon_upc,product_id,campaign
HAVING COUNT(*) > 1
)x;


SELECT coupon_upc,product_id,campaign,COUNT(*) AS dublicates
FROM row_coupon 
GROUP BY coupon_upc,product_id,campaign
HAVING COUNT(*) > 1
ORDER BY dublicates ASC;


SELECT COUNT(*) AS total,
(SELECT COUNT(*) FROM(SELECT DISTINCT * FROM row_coupon)) AS distinct_rows
FROM row_coupon;

-- flag ==>> dublicates

-- ==================================================================================================== 
-- CHECKING coupon_upc
-- ====================================================================================================


SELECT DISTINCT coupon_upc  
FROM row_coupon;

SELECT MAX(coupon_upc) AS max_coupon_upc,MIN(coupon_upc) AS min_coupon_upc
FROM row_coupon;


-- ====================================================================================================
-- CHECKING product_id
-- ====================================================================================================

SELECT DISTINCT product_id
FROM row_coupon;


SELECT MAX(product_id) AS max_product_id,MIN(product_id) AS min_product_id
FROM row_coupon;

-- =====================================================================================================

SELECT DISTINCT campaign 
FROM row_coupon
ORDER BY 1 ASC;

SELECT MAX(campaign) max_campaign,MIN(campaign) AS min_campign
FROM row_coupon;


-- =======================================================================================================



