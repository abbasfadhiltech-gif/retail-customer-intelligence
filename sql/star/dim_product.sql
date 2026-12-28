SET SEARCH_PATH TO star;

CREATE TABLE dim_product(
product_id INT PRIMARY KEY,
manufacturer INT,
department TEXT,
brand TEXT,
commodity_desc TEXT,
sub_commodity_desc TEXT,
current_size_of_product TEXT
);

TRUNCATE dim_product CASCADE;
INSERT INTO dim_product(product_id,manufacturer,department,brand,commodity_desc,sub_commodity_desc,current_size_of_product)
SELECT DISTINCT product_id,manufacturer,department,brand,commodity_desc,sub_commodity_desc,current_size_of_product
FROM clean.stg_product
WHERE product_id IS NOT NULL;

SELECT * FROM dim_product;

