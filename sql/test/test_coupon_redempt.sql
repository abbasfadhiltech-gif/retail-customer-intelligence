SET SEARCH_PATH TO test;


CREATE TABLE test_coupon_redempt AS 
SELECT * FROM 
row.row_coupon_redempt


SELECT * FROM test_coupon_redempt;

-- =========================================
-- CHECKING DUBLICATES
-- =========================================

SELECT COUNT(*) AS dublicates
FROM(
SELECT COUNT(*) 
FROM test_coupon_redempt
GROUP BY household_key,day,coupon_upc,campaign
HAVING COUNT(*) > 1
)x;

-- ==========================================
-- CHECKING NULLS
-- ==========================================

WITH nulls_checking AS(
SELECT COUNT(*) AS total,
COUNT(*) FILTER (WHERE household_key IS NULL) AS household_key,
COUNT(*) FILTER (WHERE day IS NULL) AS day,
COUNT(*) FILTER (WHERE coupon_upc IS NULL) AS coupon_upc,
COUNT(*) FILTER (WHERE campaign IS NULL) AS campaign
FROM test_coupon_redempt
)

SELECT * FROM nulls_checking;

-- ============================================
-- CHECKING household_key
-- ============================================

SELECT DISTINCT household_key 
FROM test_coupon_redempt;

SELECT MAX(household_key) AS max_household_key,MIN(household_key) AS min_household_key
FROM test_coupon_redempt;

-- =======================================================================================
-- CHECKING day
-- =======================================================================================

SELECT DISTINCT day
FROM test_coupon_redempt
ORDER BY 1;


SELECT MAX(day) AS max_day,MIN(day) AS min_day
FROM test_coupon_redempt;

-- =========================================================================================
-- CHECKING coupon_upc
-- =========================================================================================

SELECT DISTINCT coupon_upc
FROM test_coupon_redempt;


SELECT MAX(coupon_upc) AS max_coupon_upc,MIN(coupon_upc) AS min_coupon_upc
FROM test_coupon_redempt;

-- ===========================================================================================
-- CHECKING campaign
-- ===========================================================================================

SELECT DISTINCT campaign 
FROM test_coupon_redempt
ORDER BY 1;

-- =============================================================================================
