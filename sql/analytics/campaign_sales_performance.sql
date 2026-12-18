SET SEARCH_PATH TO analytics;


CREATE VIEW campaign_sales_performance AS 
SELECT c.campaign,c.description,d.start_day,d.end_day,SUM(t.sales_value) AS total_sales
FROM star.bridge_campaign_table c JOIN star.dim_campaign_desc d
	ON(c.campaign = d.campaign)
JOIN star.fct_transaction_data t
	ON(c.household_key = t.household_key)
GROUP BY c.campaign,c.description,d.start_day,d.end_day;


SELECT * FROM campaign_sales_performance
ORDER BY total_sales DESC;

