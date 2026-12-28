SET SEARCH_PATH TO star;


CREATE TABLE fct_transaction_data (
household_key INT REFERENCES dim_household_demographic(household_key),
basket_id BIGINT,day INT,
product_id INT REFERENCES dim_product (product_id),
quantity INT,
sales_value NUMERIC,
store_id INT,
retail_disc NUMERIC,
trans_time TIME WITHOUT TIME ZONE ,
week_number INT,
coupon_disc NUMERIC,
coupon_match_disc NUMERIC);

TRUNCATE fct_transaction_data CASCADE;

INSERT INTO fct_transaction_data
SELECT DISTINCT * FROM clean.stg_transaction_data;

SELECT * FROM fct_transaction_data;



