SET SEARCH_PATH TO test;


CREATE TABLE test_coupon AS 
SELECT * 
FROM row.row_coupon


SELECT * FROM test_coupon;

-- =============================
-- CHECKING DUBLICATES
-- ==============================================================================================


SELECT COUNT(*) AS dublicates
FROM(
SELECT COUNT(*) 
FROM test_coupon
GROUP BY coupon_upc,product_id,campaign
HAVING COUNT(*) > 1
)x


SELECT coupon_upc,product_id,campaign,COUNT(*) AS dublicates
FROM test_coupon 
GROUP BY coupon_upc,product_id,campaign
HAVING COUNT(*) > 1
ORDER BY dublicates ASC;


SELECT COUNT(*) AS total,
(SELECT COUNT(*) FROM(SELECT DISTINCT * FROM test_coupon)) AS distinct_rows
FROM test_coupon;

-- flag ==>> dublicates

-- ==================================================================================================== 
-- CHECKING coupon_upc
-- ====================================================================================================


SELECT DISTINCT coupon_upc  
FROM test_coupon;

SELECT MAX(coupon_upc) AS max_coupon_upc,MIN(coupon_upc) AS min_coupon_upc
FROM test_coupon;


-- ====================================================================================================
-- CHECKING product_id
-- ====================================================================================================

SELECT DISTINCT product_id
FROM test_coupon;


SELECT MAX(product_id) AS max_product_id,MIN(product_id) AS min_product_id
FROM test_coupon

-- =====================================================================================================

SELECT DISTINCT campaign 
FROM test_coupon
ORDER BY 1 ASC;

SELECT MAX(campaign) max_campaign,MIN(campaign) AS min_campign
FROM test_coupon;


-- =======================================================================================================



