SET SEARCH_PATH TO clean;


CREATE OR REPLACE VIEW stg_household_demographic AS 
SELECT * FROM row.row_household_demographic;




INSERT INTO stg_household_demographic(household_key)
SELECT DISTINCT t.household_key 
FROM row.row_transaction_data t
LEFT JOIN row.row_household_demographic d
	ON(t.household_key = d.household_key)
WHERE d.household_key IS NULL;




-- =================================================
-- =================================================


