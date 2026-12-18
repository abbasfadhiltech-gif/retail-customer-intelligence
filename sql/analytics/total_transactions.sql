SET SEARCH_PATH TO analytics;


CREATE VIEW total_transactions AS 
SELECT TO_CHAR(COUNT(*),'FM999,999,999,999') AS total_transactions
FROM star.fct_transaction_data;


SELECT * FROM total_transactions;