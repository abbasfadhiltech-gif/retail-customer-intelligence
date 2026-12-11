SET SEARCH_PATH TO clean;

CREATE VIEW stg_coupon AS
SELECT DISTINCT * FROM test.test_coupon; -- EXCLUDING DUPLICATES


SELECT * FROM stg_coupon;

-- ==================================================================
-- ==================================================================





