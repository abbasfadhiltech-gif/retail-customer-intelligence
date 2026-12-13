SET SEARCH_PATH TO star;


CREATE TABLE bridge_campaign_table (household_key INT,description TEXT,campaign INT);


INSERT INTO bridge_campaign_table 
SELECT household_key,description,campaign
FROM clean.stg_campaign_table;



SELECT * FROM bridge_campaign_table;


ALTER TABLE bridge_campaign_table
ADD PRIMARY KEY(household_key,campaign);


-- ===============================================================================================


