SELECT
    Region,
    ROUND(SUM(Units_Sold), 2) AS Total_Units_Sold,
    ROUND(AVG(Inventory_Level), 2) AS Average_Inventory,
    ROUND(
        SUM(Units_Sold) / NULLIF(AVG(Inventory_Level), 0),
        2
    ) AS Inventory_Turnover_Ratio
FROM smart_supply_chain_cleaned1
GROUP BY Region
ORDER BY Inventory_Turnover_Ratio DESC;