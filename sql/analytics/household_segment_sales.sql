SET SEARCH_PATH TO analytics;

CREATE VIEW household_segment_sales AS
SELECT h.classification_1 AS age_group,
       h.classification_3 AS income_level,
       COUNT(DISTINCT h.household_key) AS households,
       SUM(t.sales_value) AS total_sales,
       ROUND(SUM(t.sales_value) / COUNT(DISTINCT h.household_key), 2) AS sales_per_household
FROM star.fct_transaction_data t
JOIN star.dim_household_demographic h
  ON h.household_key = t.household_key
GROUP BY 1, 2
ORDER BY sales_per_household DESC;


SELECT * FROM household_segment_sales;
