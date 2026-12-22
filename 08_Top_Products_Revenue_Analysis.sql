use smart_supply_chain;
SELECT
    SKU_ID,
    SUM(Units_Sold) AS Total_Units_Sold,
    ROUND(SUM(Units_Sold * Unit_Price), 2) AS Total_Revenue,
    ROUND(SUM(Units_Sold * (Unit_Price - Unit_Cost)), 2) AS Estimated_Gross_Profit,
    ROUND(AVG(Unit_Price), 2) AS Average_Selling_Price
FROM smart_supply_chain_cleaned1
GROUP BY SKU_ID
ORDER BY Total_Revenue DESC
LIMIT 10;