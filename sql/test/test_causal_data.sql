
SET SEARCH_PATH TO test;


CREATE TABLE test_causal_data AS 
SELECT * FROM row.row_causal_data
WHERE 1 = 0;


INSERT INTO test_causal_data
SELECT * FROM row.row_causal_data;


SELECT * 
FROM test_causal_data;

-- =======================
-- CHECKING FOR DUBLICATES
-- =======================


SELECT COUNT(*) AS dublicates_cnt
FROM test_causal_data
GROUP BY product_id,store_id,week_number,display,mailer
HAVING COUNT(*) > 1;

-- =====================================================