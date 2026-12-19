SET SEARCH_PATH TO analytics;


CREATE VIEW coupon_redemption_rate_by_family_size AS
WITH coupon_redemption_rate AS(
SELECT
    COALESCE(h.classification_5, 'Unknown') AS family_size,
    COUNT(DISTINCT c.household_key) AS households_redeemed,
    COUNT(DISTINCT h.household_key) AS total_households,
    ROUND(
        100.0 * COUNT(DISTINCT c.household_key)
        / NULLIF(COUNT(DISTINCT h.household_key), 0),
        2
    ) AS redemption_rate
FROM star.dim_household_demographic h
LEFT JOIN star.fct_coupon_redempt c
    ON h.household_key = c.household_key
GROUP BY 1
ORDER BY 4 DESC
)
SELECT * FROM coupon_redemption_rate;



SELECT * FROM coupon_redemption_rate_by_family_size;