SET SEARCH_PATH TO row;

CREATE TABLE row_product (
product_id INT,
manufacturer INT,
department TEXT,
brand TEXT,
commodity_desc TEXT,
sub_commodity_desc TEXT,
current_size_of_product VARCHAR(20)
);

SELECT * FROM row_product;