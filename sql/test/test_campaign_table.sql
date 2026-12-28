SET SEARCH_PATH TO row;

-- =====================================
-- CHECKING DUBLICATES
-- =====================================


SELECT COUNT(*) AS dublicates
FROM(
SELECT COUNT(*)
FROM row_campaign_table
GROUP BY description,household_key,campaign
HAVING COUNT(*) > 1
)x;


-- ==========================================
-- CHECKING NULLS
-- ==========================================

WITH nulls_checking AS(
SELECT COUNT(*) AS total,
COUNT(*) - COUNT(description) AS description,
COUNT(*) - COUNT(household_key) AS household_key,
COUNT(*) - COUNT(campaign) AS campaign
FROM row_campaign_table
)

SELECT * FROM nulls_checking;


-- =============================================
-- CHECKING description
-- =============================================

SELECT DISTINCT description 
FROM row_campaign_table;

-- =============================================
-- CHECKING household_key
-- =============================================

SELECT DISTINCT household_key
FROM row_campaign_table;


SELECT MAX(household_key) AS max_household_key,MIN(household_key) AS min_household_key
FROM row_campaign_table;


-- =====================================================================================
-- CHECKING campaign
-- =====================================================================================


SELECT DISTINCT campaign
FROM row_campaign_table
ORDER BY 1;


-- =======================================================================================









