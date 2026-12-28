SET SEARCH_PATH TO star;

CREATE TABLE bridge_coupon(coupon_upc BIGINT,product_id INT,campaign INT);

TRUNCATE bridge_coupon;
INSERT INTO bridge_coupon
SELECT DISTINCT * FROM clean.stg_coupon
WHERE coupon_upc IS NOT NULL  AND product_id IS NOT NULL AND campaign IS NOT NULL;


ALTER TABLE bridge_coupon 
ADD PRIMARY KEY (coupon_upc,product_id,campaign);


-- ===================================================