SET SEARCH_PATH TO row;

CREATE TABLE row_coupon_redempt(
household_key INT,
day INT,
coupon_upc BIGINT,
campaign INT
);

SELECT * FROM row_coupon_redempt;