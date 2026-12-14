SET SEARCH_PATH TO clean;


CREATE VIEW stg_household_demographic AS 
SELECT * FROM test.test_household_demographic;


SELECT * FROM stg_household_demographic;


START TRANSACTION;


INSERT INTO stg_household_demographic(household_key)
SELECT DISTINCT t.household_key 
FROM test.test_transaction_data t
LEFT JOIN test.test_household_demographic d
	ON(t.household_key = d.household_key)
WHERE d.household_key IS NULL;



COMMIT;

-- =================================================
-- =================================================


