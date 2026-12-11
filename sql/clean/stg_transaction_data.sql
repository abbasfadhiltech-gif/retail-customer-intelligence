SET SEARCH_PATH TO clean;

CREATE VIEW  stg_transaction_data AS 
SELECT * FROM test.test_transaction_data;


START TRANSACTION;


-- ===================================================================
-- ROUNDING sales_value,retial_discm,coupon_disc AND coupon_match_disc
-- ===================================================================


UPDATE stg_transaction_data
SET 
sales_value = ROUND(sales_value,2),
retail_disc = ROUND(retail_disc,2),
coupon_disc = ROUND(coupon_disc,2),
coupon_match_disc = ROUND(coupon_match_disc,2);


-- =================================================
-- REMOVING TRANSACTIONS WITH ZERO QUANTITY AND SALES_VALUE GREATER THAN 0
-- =================================================


DELETE FROM stg_transaction_data
WHERE quantity = 0 AND sales_value > 0;


COMMIT;


-- =====================================================================================================
-- REMOVING TRANSACTIONS WITH ZERO QUANTITY, SALES_VALUE, RETAIL_DISC, COUPON_DISC AND COUPON_MATCH_DISC
-- ======================================================================================================


DELETE FROM stg_transaction_data
WHERE (quantity = 0 AND  sales_value = 0 AND retail_disc = 0 AND coupon_disc = 0 AND coupon_match_disc = 0);

COMMIT;


-- =========================================================================================================
-- REMOVING UNUSUAL TRANSACTIONS WHERE QUANTITY IS 0
-- =========================================================================================================


DELETE FROM stg_transaction_data
WHERE quantity = 0;

COMMIT;


-- ===========================================================================================================
-- REMOVING WHERE retail_disc > 0
-- ===========================================================================================================


DELETE FROM stg_transaction_data
WHERE retail_disc > 0;

COMMIT;


-- ==============================================================================================================


