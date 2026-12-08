SET SEARCH_PATH TO test;


CREATE TABLE test_campaign_table_desc AS 
SELECT * 
FROM row.row_campaign_desc;


SELECT * FROM test_campaign_table_desc;

-- ======================================
-- CHECKING DUBLICATES
-- ======================================

SELECT COUNT(*) AS dublicates
FROM(
SELECT COUNT(*)
FROM test_campaign_table_desc
GROUP BY description,campaign,start_day,end_day
HAVING COUNT(*) > 1
)x

-- ==========================================
-- CHECKING NULLS
-- ==========================================


WITH nulls_checking AS (
SELECT COUNT(*) AS total,
COUNT(*) - COUNT(description) AS description,
COUNT(*) - COUNT(campaign) AS campaign,
COUNT(*) - COUNT(start_day) AS start_day,
COUNT(*) - COUNT(end_day) AS end_day
FROM test_campaign_table_desc
)

SELECT * FROM nulls_checking;

-- ============================================
-- CHECKING description
-- ============================================

SELECT DISTINCT description
FROM test_campaign_table_desc;

-- ============================================
-- CHECKING campaign
-- ============================================

SELECT DISTINCT campaign
FROM test_campaign_table_desc
ORDER BY 1;

-- =============================================
-- CHECKING start_day AND end_day
-- =============================================

SELECT start_day,end_day
FROM test_campaign_table_desc
ORDER BY 1;

SELECT * FROM (
SELECT *,CASE WHEN start_day <= MAX(end_day) OVER(ORDER BY campaign
ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING) THEN 'overlap' ELSE 'normal' END AS statu
FROM test_campaign_table_desc
ORDER BY campaign
);

-- ===========================================================================================