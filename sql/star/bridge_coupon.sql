SET SEARCH_PATH TO star;

CREATE TABLE bridge_coupon AS
SELECT * FROM clean.stg_coupon;

SELECT * FROM bridge_coupon;



ALTER TABLE bridge_coupon 
ADD PRIMARY KEY (coupon_upc,product_id,campaign);


-- ===================================================