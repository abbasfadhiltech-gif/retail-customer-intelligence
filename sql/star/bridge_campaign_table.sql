SET SEARCH_PATH TO star;


CREATE TABLE bridge_campaign_table (household_key INT,description TEXT,campaign INT);


TRUNCATE bridge_campaign_table CASCADE;

INSERT INTO bridge_campaign_table 
SELECT DISTINCT household_key,description,campaign
FROM clean.stg_campaign_table
WHERE household_key IS NOT NULL AND campaign IS NOT NULL;



SELECT * FROM bridge_campaign_table;


ALTER TABLE bridge_campaign_table
ADD PRIMARY KEY(household_key,campaign);


-- ===============================================================================================


