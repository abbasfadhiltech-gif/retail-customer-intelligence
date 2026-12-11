SET SEARCH_PATH TO clean;

CREATE VIEW stg_causal_data AS
SELECT * FROM test.test_product;


SELECT * FROM stg_causal_data;


START TRANSACTION;


-- ======================================
-- nothing to clean
-- ======================================







