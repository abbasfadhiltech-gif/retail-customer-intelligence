
SET SEARCH_PATH TO test;

CREATE TABLE test_product AS 
SELECT *
FROM row.row_product;

SELECT *
FROM test_product;

-- ========================
-- CHECKING FOR DUBLICATES
-- ========================


SELECT COUNT(*) AS dublicates
FROM(
SELECT COUNT(*)
FROM test_product
GROUP BY product_id,manufacturer,department,brand,commodity_desc,sub_commodity_desc,current_size_of_product
HAVING COUNT(*) > 1
)x


-- ===================================
-- CHECKING FOR NULLS
-- ===================================

WITH nulls_checking AS (
SELECT 
COUNT(*) AS total,
COUNT(*) FILTER(WHERE product_id IS NULL) AS product_id,
COUNT(*) FILTER(WHERE product_id IS NULL) AS manufacturer,
COUNT(*) FILTER(WHERE department IS NULL) AS department,
COUNT(*) FILTER(WHERE brand IS NULL) AS brand,
COUNT(*) FILTER(WHERE commodity_desc IS NULL) AS commodity_desc,
COUNT(*) FILTER(WHERE sub_commodity_desc IS NULL) AS sub_commodity_desc,
COUNT(*) FILTER(WHERE current_size_of_product IS NULL) AS current_size_of_product
FROM test_product
)
SELECT * FROM nulls_checking;


-- ==================================================================================
-- CHECKING product_id
-- ==================================================================================


SELECT DISTINCT product_id
FROM test_product;



SELECT DISTINCT product_id
FROM test_product 
WHERE product_id < 0 OR product_id IS NULL;



-- ============================================================================
-- CHECKING manufacturer
-- ============================================================================

SELECT DISTINCT manufacturer 
FROM test_product
ORDER BY 1 ASC;

SELECT manufacturer 
FROM test_product 
WHERE manufacturer < 0 OR manufacturer IS NULL;
-- ===============================================================================
-- CHECKING department
-- ===============================================================================

SELECT department
FROM test_product
ORDER BY 1 ASC;


SELECT DISTINCT *
FROM test_product 
WHERE department IS NULL OR TRIM(department) = '';


SELECT department,COUNT(*) AS missing_department_transactions
FROM test_transaction_data t
JOIN 
test_product p
	ON(t.product_id = p.product_id)
WHERE TRIM(department) = '' OR department IS NULL
GROUP BY department;

-- flag
 
SELECT COUNT(*) AS total,
ROUND(100.0 * COUNT(*) FILTER (WHERE p.department IS NULL OR TRIM(department) = '')/ COUNT(*),2) AS missing_department_transactions_pcnt
FROM test_transaction_data t
JOIN
test_product p
	ON(p.product_id = t.product_id);


-- INVESTIGATE REQUIRED

-- ====================================================================================
-- CHECKING BRAND 
-- ====================================================================================

SELECT distinct brand 
FROM test_product;

-- ======================================================================================
-- CHECKING commodity_desc AND sub_commodity_desc
-- ======================================================================================

SELECT DISTINCT commodity_desc
FROM test_product
ORDER BY 1 ASC;


SELECT DISTINCT sub_commodity_desc
FROM test_product;

SELECT DISTINCT sub_commodity_desc 
FROM test_product
WHERE sub_commodity_desc ~ '[()]';



SELECT DISTINCT sub_commodity_desc
FROM test_product 
WHERE sub_commodity_desc LIKE '%(%'
AND sub_commodity_desc NOT LIKE '%)%';


SELECT DISTINCT sub_commodity_desc
FROM test_product 
WHERE sub_commodity_desc LIKE '%(';

SELECT DISTINCT sub_commodity_desc
FROM test_product 
WHERE sub_commodity_desc LIKE '%/)';

SELECT DISTINCT sub_commodity_desc
FROM test_product
WHERE sub_commodity_desc LIKE '*%';

SELECT DISTINCT sub_commodity_desc
FROM test_product
WHERE sub_commodity_desc ~ '\([^)]*$';

-- INVESTIGATE REQUIRED


-- ========================================================================================================

SELECT * FROM 
test_product
ORDER BY department ASC;


-- sinc departmen is missing commodity_desc,sub_commidty_desc and current_size_of_product are also missing

--- =======================================================================================================
-- CHECKING current_size_of_product
-- ========================================================================================================

SELECT DISTINCT current_size_of_product
FROM test_product;


SELECT *
FROM test_product 
WHERE TRIM(current_size_of_product) = '' OR current_size_of_product IS NULL
ORDER BY department;


SELECT DISTINCT current_size_of_product
FROM test_product 
WHERE REGEXP_REPLACE(current_size_of_product,'[0-9]','','g') = ''; -- only numbers 


SELECT DISTINCT current_size_of_product
FROM test_product 
WHERE REGEXP_REPLACE(current_size_of_product,'[a-zA-Z]','','g') = ''; -- only letters


SELECT DISTINCT current_size_of_product
FROM test_product 
WHERE current_size_of_product ~ '[0-9]' AND current_size_of_product ~ '[a-zA-Z]'; -- alphanumeric data

select current_size_of_product FROM test_product
WHERE current_size_of_product~ 'INCH';

select current_size_of_product FROM test_product
WHERE current_size_of_product LIKE '%*';


select current_size_of_product FROM test_product
WHERE current_size_of_product LIKE '-%';

select current_size_of_product FROM test_product
WHERE current_size_of_product LIKE '+%';


-- =======================================================================================







-- INVESTIGATE REQUIRED

-- =========================================================================================================








