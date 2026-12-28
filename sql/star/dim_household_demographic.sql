SET SEARCH_PATH TO star;

CREATE TABLE 
dim_household_demographic (
household_key INT PRIMARY KEY,
classification_1 TEXT,
classification_2 TEXT,
classification_3 TEXT,
homeowner_desc TEXT,
classification_4 TEXT,
classification_5 TEXT,
kid_category_desc TEXT
);

TRUNCATE dim_household_demographic CASCADE;

INSERT INTO dim_household_demographic 
(
household_key,
classification_1,
classification_2,
classification_3,
homeowner_desc, 
classification_4,
classification_5,
kid_category_desc)
SELECT DISTINCT 
household_key,
classification_1,
classification_2,
classification_3,
homeowner_desc, 
classification_4,
classification_5,
kid_category_desc
FROM clean.stg_household_demographic
WHERE household_key IS NOT NULL;

