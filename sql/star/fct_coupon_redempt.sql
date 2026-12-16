SET SEARCH_PATH TO star;


CREATE TABLE fct_coupon_redempt (
household_key INT REFERENCES dim_household_demographic(household_key),
day INT,
coupon_upc BIGINT,
campaign INT REFERENCES dim_campaign_desc(campaign)
)


INSERT INTO fct_coupon_redempt
SELECT * FROM clean.stg_coupon_redempt;




