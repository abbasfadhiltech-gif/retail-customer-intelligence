SET SEARCH_PATH TO clean;

CREATE VIEW stg_coupon_redempt AS
SELECT * FROM test.test_coupon_redempt;

SELECT * FROM stg_coupon_redempt;


-- ======================================
-- EVERYTHING GOOD
-- ======================================