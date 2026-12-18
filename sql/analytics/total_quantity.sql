SET SEARCH_PATH TO analytics;


CREATE VIEW total_quantity AS 
SELECT TO_CHAR(SUM(quantity),'FM999,999,999,999') AS total_quantity 
FROM star.fct_transaction_data;


SELECT * FROM total_quantity;




