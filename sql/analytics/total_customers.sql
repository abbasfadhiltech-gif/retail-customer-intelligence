SET SEARCH_PATH TO analytics;


CREATE VIEW total_customers AS
SELECT TO_CHAR(COUNT(DISTINCT household_key),'FM999,999,999,999') AS total_customers
FROM star.fct_transaction_data;


SELECT * FROM total_customers;