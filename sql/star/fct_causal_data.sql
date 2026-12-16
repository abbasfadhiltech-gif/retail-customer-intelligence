SET SEARCH_PATH TO star;


CREATE TABLE fct_causal_data(
product_id INT REFERENCES dim_product(product_id),
store_id INT,
week_number INT,
display CHAR(1),
mailer CHAR(1)
)


SELECT * FROM fct_causal_data;


INSERT INTO fct_causal_data
SELECT * FROM clean.stg_causal_data;