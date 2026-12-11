SET SEARCH_PATH TO clean;

CREATE VIEW stg_product AS
SELECT * FROM test.test_product;


SELECT * FROM stg_product;


START TRANSACTION;


-- ===============================================
-- REMOVING MISSING DEPARTMENT PRODUCTS
-- ===============================================


DELETE FROM stg_product
WHERE TRIM(department) = '' OR department IS NULL;

COMMIT;


-- ===================================================
-- REMOVING UNUSUAL CHARACTERS FROM sub_commodity_desc
-- ===================================================


UPDATE stg_product
SET sub_commodity_desc = REPLACE(sub_commodity_desc,'(','')
WHERE sub_commodity_desc LIKE '%(';



UPDATE stg_product
SET sub_commodity_desc = CONCAT(sub_commodity_desc,')')
WHERE sub_commodity_desc LIKE '%(%' 
AND sub_commodity_desc NOT LIKE '%)%';



UPDATE stg_product
SET sub_commodity_desc = LTRIM(sub_commodity_desc, '*')
WHERE sub_commodity_desc LIKE '*%'



UPDATE stg_product
SET sub_commodity_desc = REGEXP_REPLACE(sub_commodity_desc, '/\)$','')
WHERE sub_commodity_desc LIKE '%/)';

UPDATE stg_product
SET sub_commodity_desc = sub_commodity_desc || ')'
WHERE sub_commodity_desc ~ '\([^)]*$';


COMMIT;



-- ==============================================================================
-- current_size_of_product
-- ==============================================================================


UPDATE stg_product
SET current_size_of_product = NULL
WHERE TRIM(current_size_of_product) = '';


UPDATE stg_product
SET current_size_of_product = '0' || current_size_of_product
WHERE current_size_of_product LIKE '.%';

UPDATE stg_product
SET current_size_of_product = REPLACE(current_size_of_product,'.','')
WHERE current_size_of_product LIKE '%.';

UPDATE stg_product
SET current_size_of_product = REGEXP_REPLACE(TRIM(current_size_of_product), '\s+', ' ', 'g');

UPDATE stg_product
SET current_size_of_product = LTRIM(current_size_of_product, '* ')
WHERE current_size_of_product LIKE '*%';


UPDATE stg_product 
SET current_size_of_product = REGEXP_REPLACE(TRIM(current_size_of_product), '\s+', ' ', 'g')
WHERE current_size_of_product ~ 'INCH';

UPDATE stg_product
SET current_size_of_product = RTRIM(current_size_of_product,'*')
WHERE current_size_of_product LIKE '%*';

UPDATE stg_product
SET current_size_of_product = RTRIM(current_size_of_product,'+')
WHERE current_size_of_product LIKE '+%';

UPDATE stg_product
SET current_size_of_product = LTRIM(current_size_of_product,':')
WHERE current_size_of_product LIKE ':%';

UPDATE stg_product
SET current_size_of_product = LTRIM(current_size_of_product,'L')
WHERE current_size_of_product =  'L 750ML';

UPDATE stg_product
SET current_size_of_product = LTRIM(current_size_of_product,'L')
WHERE current_size_of_product =  'L 1 LB';
UPDATE stg_product
SET current_size_of_product = LTRIM(current_size_of_product,'L')
WHERE current_size_of_product =  'N 1 LB';

UPDATE stg_product
SET current_size_of_product = LTRIM(current_size_of_product,'-')
WHERE current_size_of_product LIKE '-%';

UPDATE stg_product
SET current_size_of_product = LTRIM(current_size_of_product,'+')
WHERE current_size_of_product LIKE '+%';

UPDATE stg_product
SET current_size_of_product =
    REGEXP_REPLACE(
        current_size_of_product,
        '^[A-Z]+\s+',
        ''
   )
WHERE current_size_of_product ~ '^[A-Z]+\s+';



UPDATE stg_product
SET current_size_of_product = REGEXP_REPLACE(current_size_of_product,'.','')
WHERE current_size_of_product LIKE '.%';



UPDATE stg_product
SET current_size_of_product = REGEXP_REPLACE(current_size_of_product,'@','','g');

UPDATE stg_product
SET current_size_of_product = TRIM(current_size_of_product);

COMMIT;


-- ===================================================================================






