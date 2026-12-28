SET SEARCH_PATH TO star;

CREATE TABLE dim_campaign_desc AS
SELECT * FROM clean.stg_campaign_desc
WHERE 1 = 0;

TRUNCATE dim_campaign_desc CASCADE;

INSERT INTO dim_campaign_desc
SELECT DISTINCT * FROM clean.stg_campaign_desc
WHERE campaign IS NOT NULL;

ALTER TABLE dim_campaign_desc
ADD PRIMARY KEY(campaign);

