
SET SEARCH_PATH TO test;


CREATE TABLE test_causal_data AS 
SELECT * 
FROM row.causal_data;


SELECT * 
FROM test_causal_data
LIMIT 10;

-- ====================================================
-- CHECKING FOR DUBLICATES
-- ====================================================

SELECT COUNT(*) AS dublicates FROM(
SELECT COUNT(*) 
FROM test_causal_data
GROUP BY product_id,store_id,week_number,display,mailer
HAVING COUNT(*) > 1
)x;

-- =====================================================
-- CHECKING FOR NULLS
-- =====================================================

WITH nulls_checking AS (
SELECT COUNT(*) AS total,
COUNT(*) FILTER (WHERE product_id IS NULL) AS product_id,
COUNT(*) FILTER (WHERE store_id IS NULL) AS store_id,
COUNT(*) FILTER (WHERE week_number IS NULL) AS week_number,
COUNT(*) FILTER (WHERE display IS NULL) AS display,
COUNT(*) FILTER (WHERE mailer IS NULL) AS mailer
FROM test_causal_data
)

SELECT * FROM nulls_checking;

-- =======================================================
-- CHECKING product_id
-- =======================================================

SELECT DISTINCT product_id 
FROM test_causal_data;


SELECT MAX(product_id) AS max_product_id, MIN(product_id) AS min_product_id
FROM test_causal_data;


-- ========================================================
-- CHECKING store_id
-- ========================================================


SELECT DISTINCT store_id 
FROM test_causal_data;

SELECT MAX(store_id) AS max_store_id,MIN(store_id) AS min_store_id
FROM test_causal_data;


-- ==========================================================
-- CHECKING week_number 
-- ==========================================================
SELECT DISTINCT week_number 
FROM test_causal_data;

-- ===========================================================
-- CHECKING display
-- ===========================================================

SELECT DISTINCT display 
FROM test_causal_data;

-- ===========================================================
-- CHECKING mailer
-- ===========================================================

SELECT DISTINCT mailer
FROM test_causal_data;

-- ===========================================================

