SET SEARCH_PATH TO test;

CREATE TABLE test_transaction_data AS
SELECT *
FROM row.row_transaction_data

SELECT *
FROM test_transaction_data;


-- ============================================================
-- 1. CHECKING FOR DUBLICATES
-- ============================================================


SELECT COUNT(*) AS dublicates
FROM (
    SELECT *,
        COUNT(*) OVER (
            PARTITION BY
                household_key,
                basket_id,
                day,
                product_id,
                quantity,
                sales_value,
                store_id,
                retail_disc,
                trans_time,
                week_number,
                coupon_disc,
                coupon_match_disc
        ) AS cnt
    FROM test_transaction_data
) x
WHERE cnt > 1;


-- ============================================================
-- 2. CHECKING FOR NULLS
-- ============================================================


WITH nulls_checking AS (
    SELECT
        COUNT(*) AS total,
        COUNT(*) - COUNT(household_key) AS household_key,
        COUNT(*) - COUNT(basket_id) AS basket_id,
        COUNT(*) - COUNT(day) AS day,
        COUNT(*) - COUNT(product_id) AS product_id,
        COUNT(*) - COUNT(quantity) AS quantity,
        COUNT(*) - COUNT(sales_value) AS sales_value,
        COUNT(*) - COUNT(store_id) AS store_id,
        COUNT(*) - COUNT(retail_disc) AS retail_disc,
        COUNT(*) - COUNT(trans_time) AS trans_time,
        COUNT(*) - COUNT(week_number) AS week_number,
        COUNT(*) - COUNT(coupon_disc) AS coupon_disc,
        COUNT(*) - COUNT(coupon_match_disc) AS coupon_match_disc
    FROM test_transaction_data
)

SELECT *
FROM nulls_checking;


-- ============================================================
-- 3. CHECKING HOUSEHOLD_KEY
-- ============================================================


SELECT
    MAX(household_key) AS max_household_key,
    MIN(household_key) AS min_household_key
FROM test_transaction_data;


-- ============================================================
-- 4. CHECKING BASKET_ID
-- ============================================================


SELECT
    MAX(basket_id) AS max_basket_id,
    MIN(basket_id) AS min_basket_id
FROM test_transaction_data;


-- ============================================================
-- 5. CHECKING DAY
-- ============================================================


SELECT
    MAX(day) AS max_day,
    MIN(day) AS min_day
FROM test_transaction_data;


-- ============================================================
-- 6. CHECKING PRODUCT_ID
-- ============================================================


SELECT
    MAX(product_id) AS max_product_id,
    MIN(product_id) AS min_product_id
FROM test_transaction_data;


-- ============================================================
-- 7. CHECKING QUANTITY
-- ============================================================


SELECT
    MAX(quantity) AS max_quantity,
    MIN(quantity) AS min_quantity,
    AVG(quantity) AS avg_quantity
FROM test_transaction_data;



SELECT t.quantity,p.department,p.current_size_of_product FROM 
test_transaction_data t
JOIN  
test_product p
	ON(p.product_id = t.product_id)
WHERE t.quantity = (SELECT MAX(quantity) FROM test_transaction_data);




WITH quantity AS (
    SELECT
        quantity,
        SUM(sales_value) AS sales_value
    FROM test_transaction_data
    GROUP BY quantity
	ORDER BY quantity
),

zero_quantity AS (
    SELECT
        quantity,
        sales_value
    FROM test_transaction_data
    WHERE quantity = 0
      AND sales_value > 0
    ORDER BY sales_value DESC
),

pcnt AS (
    SELECT
        COUNT(*) AS total,
        ROUND(
            100.0 * COUNT(*) FILTER (
                WHERE quantity = 0 AND sales_value > 0
            ) / COUNT(*), 5
        ) AS pcnt
    FROM test_transaction_data
)

SELECT *
FROM zero_quantity;


-- quantity = 0 but sales value > 0 so -> flag


-- ============================================================
-- 9. CHECKING SALES_VALUE
-- ============================================================


SELECT
    MAX(sales_value) AS max_sales_value,
    MIN(sales_value) AS min_sales_value,
	AVG(sales_value) AS avg_sales_value
FROM test_transaction_data;


-- Checking Sales_value's Outliers Using The Median Absolute Deviatio

WITH median AS (
SELECT p.department,PERCENTILE_CONT(0.5) 
WITHIN GROUP (ORDER BY t.sales_value) AS median
FROM test_transaction_data t
JOIN 
test_product p
	ON(t.product_id = p.product_id)
GROUP BY p.department
),
diviation AS (
SELECT t.*,p.department,m.median,ABS(m.median - t.sales_value) AS diviation
FROM test_transaction_data t
JOIN 
test_product p
	ON(t.product_id = p.product_id)
JOIN
median m
	ON(p.department = m.department)
),
mad AS (
SELECT department,PERCENTILE_CONT(0.5)
WITHIN GROUP(ORDER BY diviation) AS mad
FROM diviation
GROUP BY department
),
score AS (
SELECT d.*,m.mad,(diviation / NULLIF(mad,0)) * 0.6745 AS score
FROM diviation d
JOIN 
mad m 
	ON(d.department = m.department)
),
status AS (
SELECT *,
CASE WHEN score > 3.5 THEN 'outlier'
WHEN mad = 0  THEN 'cannot determine'
WHEN sales_value IS NULL THEN 'missing value'
ELSE 'normal'
END AS statu
FROM score
),
pcnt AS (
SELECT COUNT(*) AS total,
ROUND(100.0 * COUNT(*) FILTER (WHERE statu = 'outlier')/ COUNT(*),5) AS outliers,
ROUND(100.0 * COUNT(*) FILTER (WHERE statu = 'cannot determine')/ COUNT(*),5) AS cannot_detrmine,
ROUND(100.0 * COUNT(*) FILTER (WHERE statu = 'missing_value')/COUNT(*),5) AS missing_value,
ROUND(100.0 * COUNT(*) FILTER (WHERE statu = 'normal') /COUNT(*),5) AS normal
FROM status
)
SELECT * FROM pcnt;
-- =========================================================================================

SELECT COALESCE(NULLIF(TRIM(department), ''), 'UNKNOWN') AS department,
COUNT(*) AS cnt,SUM(t.sales_value) 
FROM test_transaction_data t 
JOIN test_product p
	ON(p.product_id = t.product_id)
WHERE (quantity = 0 AND  sales_value = 0 AND retail_disc = 0 AND coupon_disc = 0 AND coupon_match_disc = 0) 
GROUP BY department;


-- zero quantity,sales_value,retail_disc,coupon_disc and coupon_match_disc >> unusual transactions >> flag

SELECT COALESCE(NULLIF(TRIM(department), ''), 'UNKNOWN') AS department,
COUNT(*) AS cnt,SUM(t.sales_value) 
FROM test_transaction_data t 
JOIN test_product p
	ON(p.product_id = t.product_id)
WHERE (quantity = 0) 
GROUP BY department;

-- zero quantity which is unusual transaction and the large mount of it in the unkown department >> flag
-- =========================================================================================================
-- 10. CHECKING STORE_ID
-- =========================================================================================================


SELECT
    MAX(store_id) AS max_store_id,
    MIN(store_id) AS min_store_id
FROM test_transaction_data;


-- ============================================================
-- 11. CHECKING RETAIL_DISC
-- ============================================================
SELECT
    MAX(retail_disc) AS max_retail_disc,
    MIN(retail_disc) AS min_retail_disc,
    AVG(retail_disc) AS avg_retail_disc
FROM test_transaction_data;

SELECT * 
FROM test_transaction_data
ORDER BY retail_disc ASC;

SELECT * 
FROM test_transaction_data
WHERE retail_disc > 0;

-- positive values for retail_disc which is wrong




WITH pcnt AS (
    SELECT
        COUNT(*) AS total,
        ROUND(
            100.0 * COUNT(*) FILTER (
                WHERE retail_disc > 0
            ) / COUNT(*), 5
        ) AS positive_values
    FROM test_transaction_data
)

SELECT *
FROM pcnt;


-- INVESTIGATE REQUIRED


-- ===========================================================
-- 12. CHECKING TRANS_TIME
-- ===========================================================


SELECT
    MAX(trans_time) AS max_trans_time,
    MIN(trans_time) AS min_trans_time
FROM test_transaction_data;


-- ============================================================
-- 13. CHECKING WEEK_NUMBER
-- ============================================================


SELECT
    MAX(week_number) AS max_week_number,
    MIN(week_number) AS min_week_number
FROM test_transaction_data;


-- ============================================================
-- 14. CHECKING COUPON_DISC
-- ============================================================


SELECT coupon_disc
FROM test_transaction_data
WHERE coupon_disc > 0;


-- ============================================================
-- 15. CHECKING COUPON_MATCH_DISC
-- ============================================================


SELECT coupon_match_disc
FROM test_transaction_data
WHERE coupon_match_disc > 0;


-- ============================================================
-- CHECKING WHETHER HOUSEHOLDS EXIST IN THE DEMOGRAPHIC TABLE
-- ============================================================

SELECT COUNT(DISTINCT household_key)
FROM test_transaction_data;


SELECT COUNT(DISTINCT household_key)
FROM test_household_demographic;


SELECT COUNT(*) FROM(
SELECT DISTINCT t.household_key , d.*
FROM test_transaction_data t
LEFT JOIN test_household_demographic d
    ON t.household_key = d.household_key
WHERE d.household_key IS NULL
)x

-- flag

-- =============================================================