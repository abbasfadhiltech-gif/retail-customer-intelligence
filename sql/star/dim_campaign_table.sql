SET SEARCH_PATH TO star;

CREATE TABLE dim_campaign_desc AS
SELECT * FROM clean.stg_campaign_desc;


SELECT * FROM dim_campaign_desc;


ALTER TABLE dim_campaign_desc
ADD PRIMARY KEY(campaign);

