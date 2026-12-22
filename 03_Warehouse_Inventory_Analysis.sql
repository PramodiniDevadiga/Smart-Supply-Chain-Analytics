SELECT
    Warehouse_ID,
    COUNT(*) AS Total_Records,
    SUM(Inventory_Level) AS Total_Inventory,
    ROUND(AVG(Inventory_Level), 2) AS Average_Inventory,
    MIN(Inventory_Level) AS Minimum_Inventory,
    MAX(Inventory_Level) AS Maximum_Inventory
FROM smart_supply_chain_cleaned1
GROUP BY Warehouse_ID
ORDER BY Average_Inventory DESC;