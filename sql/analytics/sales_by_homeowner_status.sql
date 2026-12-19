SET SEARCH_PATH TO analytics;

CREATE VIEW sales_by_homeowner_status AS
SELECT COALESCE(h.homeowner_desc, 'Unknown') AS homeowner_desc,
       SUM(t.sales_value) AS sales
FROM star.fct_transaction_data t
JOIN star.dim_household_demographic h
  ON t.household_key = h.household_key
GROUP BY 1
ORDER BY 2 DESC;

SELECT * FROM sales_by_homeowner_status;

