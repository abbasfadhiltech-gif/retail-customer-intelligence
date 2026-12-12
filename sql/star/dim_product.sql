SET SEARCH_PATH TO star;

CREATE TABLE dim_product(
product_key INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
product_id INT NOT NULL UNIQUE,
manufacturer INT,
department TEXT,
brand TEXT,
commodity_desc TEXT,
sub_commodity_desc TEXT,
current_size_of_product TEXT
)

INSERT INTO dim_product(product_id,manufacturer,department,brand,commodity_desc,sub_commodity_desc,current_size_of_product)
SELECT product_id,manufacturer,department,brand,commodity_desc,sub_commodity_desc,current_size_of_product
FROM clean.stg_product;

SELECT * FROM dim_product;

