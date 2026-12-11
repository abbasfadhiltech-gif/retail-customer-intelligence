SET SEARCH_PATH TO clean;


CREATE VIEW stg_campaign_table AS
SELECT * FROM test.test_campaign_table;

SELECT * FROM stg_campaign_table;


-- ======================================
-- EVERYTHING GOOD
-- ======================================