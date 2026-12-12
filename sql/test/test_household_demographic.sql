SET SEARCH_PATH TO test;

CREATE TABLE test_household_demographic AS
SELECT *
FROM row.row_household_demographic;


SELECT * FROM test_household_demographic;

-- ============================================
-- CHECKING DUBLICATES
-- ============================================

SELECT COUNT(*) AS dublicates FROM(
SELECT COUNT(*) 
FROM test_household_demographic
GROUP BY classification_1,
classification_2,
classification_3,
homeowner_desc,
classification_4,
classification_5,
kid_category_desc,
household_key
HAVING COUNT(*) > 1
)x

-- =============================================
-- CHECKING NULLS
-- =====================================================

WITH nulls_checking AS (
SELECT COUNT(*) AS total,
COUNT(*) - COUNT(classification_1) AS classification_1,
COUNT(*) - COUNT(classification_2) AS classification_2,
COUNT(*) - COUNT(classification_3) AS classification_3,
COUNT(*) - COUNT(homeowner_desc) AS homeowner_desc,
COUNT(*) - COUNT(classification_4) AS classification_4,
COUNT(*) - COUNT(classification_5) AS classification_5,
COUNT(*) - COUNT(kid_category_desc) AS kid_category_desc,
COUNT(*) - COUNT(household_key) AS household_key
FROM test_household_demographic
)

SELECT * FROM nulls_checking;


-- =========================================================
-- CHECKING classification_1 >> AGE GROUP
-- =========================================================
SELECT * FROM(
SELECT DISTINCT classification_1
FROM test_household_demographic
)x
ORDER BY REGEXP_REPLACE(classification_1,'[^0-9]','','g')::INT


-- ===========================================================
-- CHECKING classification_2  METERIAN STATUS (CODED)
-- ===========================================================

SELECT DISTINCT classification_2
FROM test_household_demographic;

-- ============================================================
-- CHECKING classification_3 >> INCOME LEVEL
-- ============================================================

SELECT *
FROM(
SELECT DISTINCT classification_3 
FROM test_household_demographic
)
ORDER BY translate(lower(classification_3),'abcdefghijklmnopqrstuvwxyz','')::INT

-- =======================================================================
-- CHECKING homeowner_desc
-- =======================================================================

SELECT DISTINCT homeowner_desc
FROM test_household_demographic;

-- =======================================================================================
-- CHECKING classification_4 >> HOUSEHOLD COMPOSIITION (SUCH IS SINGLE OR ADULTS WITH KIDS)
-- =======================================================================================
SELECT * FROM(
SELECT DISTINCT classification_4
FROM test_household_demographic
)x
ORDER BY REGEXP_REPLACE(classification_4,'[^0-9]','','g');

-- ========================================================================
-- CHECKING classification_5 >> HOUSEHOLD SIZE
-- ========================================================================
SELECT * FROM (
SELECT DISTINCT classification_5
FROM test_household_demographic
)
ORDER BY REGEXP_REPLACE(classification_5,'[^0-9]','','g');

-- 5+ means five or more people

-- ==========================================================================
-- CHECKING kid_category_desc
-- ==========================================================================

SELECT DISTINCT kid_category_desc
FROM test_household_demographic;

-- 3+ means 3 or more kids

-- ==================================================================================
-- CHECKING household_key
-- ===================================================================================

SELECT DISTINCT household_key
FROM test_household_demographic;


SELECT MAX(household_key) AS max_household_key,MIN(household_key) AS min_household_key
FROM test_household_demographic;


-- ====================================================================================
