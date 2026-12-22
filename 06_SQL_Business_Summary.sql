SELECT
    COUNT(*) AS Total_Records,
    SUM(Units_Sold) AS Total_Units_Sold,
    ROUND(AVG(Units_Sold), 2) AS Average_Units_Sold,
    SUM(Inventory_Level) AS Total_Inventory,
    ROUND(AVG(Inventory_Level), 2) AS Average_Inventory,
    ROUND(SUM(Units_Sold * Unit_Price), 2) AS Total_Revenue,
    ROUND(SUM(Units_Sold * Unit_Cost), 2) AS Total_Product_Cost,
    ROUND(SUM(Units_Sold * (Unit_Price - Unit_Cost)), 2) AS Estimated_Gross_Profit,
    ROUND(
        SUM(Units_Sold * (Unit_Price - Unit_Cost))
        / NULLIF(SUM(Units_Sold * Unit_Price), 0) * 100,
        2
    ) AS Gross_Profit_Margin,
    SUM(Stockout_Flag) AS Total_Stockouts,
    SUM(CASE
        WHEN Inventory_Level <= Reorder_Point THEN 1
        ELSE 0
    END) AS Reorder_Required_Records
FROM smart_supply_chain_cleaned1;