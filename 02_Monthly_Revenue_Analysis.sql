USE smart_supply_chain;
SELECT COUNT(*) AS Total_Records
FROM smart_supply_chain_cleaned1;
show tables;
DESCRIBE smart_supply_chain_cleaned1;
SELECT SUM(Units_Sold) AS Total_Units_Sold
FROM smart_supply_chain_cleaned1;
SELECT ROUND(AVG(Units_Sold), 2) AS Average_Units_Sold
FROM smart_supply_chain_cleaned1;
SELECT SUM(Inventory_Level) AS Total_Inventory
FROM smart_supply_chain_cleaned1;
SELECT ROUND(AVG(Inventory_Level), 2) AS Average_Inventory
FROM smart_supply_chain_cleaned1;
SELECT
    Region,
    SUM(Units_Sold) AS Total_Units_Sold
FROM smart_supply_chain_cleaned1
GROUP BY Region
ORDER BY Total_Units_Sold DESC;

SELECT
    Region,
    SUM(Units_Sold) AS Total_Units_Sold,
    ROUND(AVG(Units_Sold), 2) AS Average_Units_Sold
FROM smart_supply_chain_cleaned1
GROUP BY Region
ORDER BY Total_Units_Sold DESC;
SELECT
    SKU_ID,
    SUM(Units_Sold) AS Total_Units_Sold,
    ROUND(AVG(Units_Sold), 2) AS Average_Units_Sold
FROM smart_supply_chain_cleaned1
GROUP BY SKU_ID
ORDER BY Total_Units_Sold DESC
LIMIT 10;

SELECT
    Warehouse_ID,
    SUM(Units_Sold) AS Total_Units_Sold,
    ROUND(AVG(Inventory_Level), 2) AS Average_Inventory,
    SUM(Inventory_Level) AS Total_Inventory
FROM smart_supply_chain_cleaned1
GROUP BY Warehouse_ID
ORDER BY Total_Units_Sold DESC;
SELECT
    Supplier_ID,
    ROUND(AVG(Supplier_Lead_Time_Days), 2) AS Average_Lead_Time,
    MIN(Supplier_Lead_Time_Days) AS Minimum_Lead_Time,
    MAX(Supplier_Lead_Time_Days) AS Maximum_Lead_Time,
    COUNT(*) AS Total_Records
FROM smart_supply_chain_cleaned1
GROUP BY Supplier_ID
ORDER BY Average_Lead_Time DESC;
SELECT
    Promotion_Flag,
    COUNT(*) AS Total_Records,
    SUM(Units_Sold) AS Total_Units_Sold,
    ROUND(AVG(Units_Sold), 2) AS Average_Units_Sold
FROM smart_supply_chain_cleaned1
GROUP BY Promotion_Flag
ORDER BY Promotion_Flag;
SELECT
    ROUND(
        (
            AVG(CASE WHEN Promotion_Flag = 1 THEN Units_Sold END) -
            AVG(CASE WHEN Promotion_Flag = 0 THEN Units_Sold END)
        ) /
        AVG(CASE WHEN Promotion_Flag = 0 THEN Units_Sold END) * 100,
        2
    ) AS Promotion_Sales_Impact_Percentage
FROM smart_supply_chain_cleaned1;

SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN Inventory_Level <= Reorder_Point THEN 1
        ELSE 0
    END) AS Reorder_Required,
    ROUND(
        SUM(CASE
            WHEN Inventory_Level <= Reorder_Point THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS Reorder_Percentage
FROM smart_supply_chain_cleaned1;
SELECT
    Region,
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN Inventory_Level <= Reorder_Point THEN 1
        ELSE 0
    END) AS Reorder_Required,
    ROUND(
        SUM(CASE
            WHEN Inventory_Level <= Reorder_Point THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS Reorder_Percentage
FROM smart_supply_chain_cleaned1
GROUP BY Region
ORDER BY Reorder_Percentage DESC;
SELECT
    Warehouse_ID,
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN Inventory_Level <= Reorder_Point THEN 1
        ELSE 0
    END) AS Reorder_Required,
    ROUND(
        SUM(CASE
            WHEN Inventory_Level <= Reorder_Point THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS Reorder_Percentage
FROM smart_supply_chain_cleaned1
GROUP BY Warehouse_ID
ORDER BY Reorder_Percentage DESC;

SELECT
    COUNT(*) AS Total_Records,
    SUM(Stockout_Flag) AS Total_Stockouts,
    ROUND(
        SUM(Stockout_Flag) * 100.0 / COUNT(*),
        2
    ) AS Stockout_Percentage
FROM smart_supply_chain_cleaned1;

SELECT
    Region,
    COUNT(*) AS Total_Records,
    SUM(Stockout_Flag) AS Total_Stockouts,
    ROUND(
        SUM(Stockout_Flag) * 100.0 / COUNT(*),
        2
    ) AS Stockout_Percentage
FROM smart_supply_chain_cleaned1
GROUP BY Region
ORDER BY Stockout_Percentage DESC;

SELECT
    Warehouse_ID,
    COUNT(*) AS Total_Records,
    SUM(Stockout_Flag) AS Total_Stockouts,
    ROUND(
        SUM(Stockout_Flag) * 100.0 / COUNT(*),
        2
    ) AS Stockout_Percentage
FROM smart_supply_chain_cleaned1
GROUP BY Warehouse_ID
ORDER BY Stockout_Percentage DESC;

SELECT
    ROUND(SUM(Units_Sold * Unit_Price), 2) AS Total_Revenue
FROM smart_supply_chain_cleaned1;

SELECT
    Region,
    ROUND(SUM(Units_Sold * Unit_Price), 2) AS Total_Revenue
FROM smart_supply_chain_cleaned1
GROUP BY Region
ORDER BY Total_Revenue DESC;

SELECT
    SKU_ID,
    ROUND(SUM(Units_Sold * Unit_Price), 2) AS Total_Revenue
FROM smart_supply_chain_cleaned1
GROUP BY SKU_ID
ORDER BY Total_Revenue DESC
LIMIT 10;

SELECT
    ROUND(SUM(Units_Sold * Unit_Price), 2) AS Total_Revenue,
    ROUND(SUM(Units_Sold * Unit_Cost), 2) AS Total_Cost,
    ROUND(
        SUM(Units_Sold * (Unit_Price - Unit_Cost)),
        2
    ) AS Estimated_Gross_Profit
FROM smart_supply_chain_cleaned1;

USE smart_supply_chain;
DESCRIBE smart_supply_chain_cleaned1;
SELECT *
FROM smart_supply_chain_cleaned1
LIMIT 5;
SHOW COLUMNS FROM smart_supply_chain_cleaned1;
ALTER TABLE smart_supply_chain_cleaned1
CHANGE COLUMN `ï»¿Date` `Date` DATE;
ALTER TABLE smart_supply_chain_cleaned1
ADD COLUMN Date_New DATE;
UPDATE smart_supply_chain_cleaned1
SET Date_New = STR_TO_DATE(`ï»¿Date`, '%m/%d/%Y');
SELECT
    `ï»¿Date`,
    Date_New
FROM smart_supply_chain_cleaned1
LIMIT 10;
SELECT
    `ï»¿Date`,
    Date_New
FROM smart_supply_chain_cleaned1
LIMIT 10;
ALTER TABLE smart_supply_chain_cleaned1
DROP COLUMN `ï»¿Date`;
ALTER TABLE smart_supply_chain_cleaned1
CHANGE COLUMN Date_New Date DATE;
DESCRIBE smart_supply_chain_cleaned1;
SELECT
    MONTH(Date) AS Month_Number,
    MONTHNAME(Date) AS Month_Name,
    SUM(Units_Sold) AS Total_Units_Sold,
    ROUND(AVG(Units_Sold), 2) AS Average_Units_Sold
FROM smart_supply_chain_cleaned1
GROUP BY MONTH(Date), MONTHNAME(Date)
ORDER BY Month_Number;
SELECT
    MONTH(Date) AS Month_Number,
    MONTHNAME(Date) AS Month_Name,
    SUM(Units_Sold) AS Total_Units_Sold,
    ROUND(AVG(Units_Sold), 2) AS Average_Units_Sold
FROM smart_supply_chain_cleaned1
GROUP BY MONTH(Date), MONTHNAME(Date)
ORDER BY Month_Number;

SELECT
    Supplier_ID,
    ROUND(AVG(Supplier_Lead_Time_Days), 2) AS Average_Lead_Time,
    MIN(Supplier_Lead_Time_Days) AS Minimum_Lead_Time,
    MAX(Supplier_Lead_Time_Days) AS Maximum_Lead_Time,
    COUNT(*) AS Total_Records
FROM smart_supply_chain_cleaned1
GROUP BY Supplier_ID
ORDER BY Average_Lead_Time DESC;


# Promotion Performance
SELECT
    Promotion_Flag,
    COUNT(*) AS Total_Records,
    SUM(Units_Sold) AS Total_Units_Sold,
    ROUND(AVG(Units_Sold), 2) AS Average_Units_Sold
FROM smart_supply_chain_cleaned1
GROUP BY Promotion_Flag
ORDER BY Promotion_Flag;

SELECT
    ROUND(
        (
            AVG(CASE WHEN Promotion_Flag = 1 THEN Units_Sold END)
            -
            AVG(CASE WHEN Promotion_Flag = 0 THEN Units_Sold END)
        )
        /
        AVG(CASE WHEN Promotion_Flag = 0 THEN Units_Sold END) * 100,
        2
    ) AS Promotion_Sales_Impact_Percentage
FROM smart_supply_chain_cleaned1;

SELECT
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN Inventory_Level <= Reorder_Point THEN 1
        ELSE 0
    END) AS Reorder_Required_Records,
    ROUND(
        SUM(CASE
            WHEN Inventory_Level <= Reorder_Point THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS Reorder_Percentage
FROM smart_supply_chain_cleaned1;

SELECT
    Region,
    COUNT(*) AS Total_Records,
    SUM(CASE
        WHEN Inventory_Level <= Reorder_Point THEN 1
        ELSE 0
    END) AS Reorder_Required,
    ROUND(
        SUM(CASE
            WHEN Inventory_Level <= Reorder_Point THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS Reorder_Percentage
FROM smart_supply_chain_cleaned1
GROUP BY Region
ORDER BY Reorder_Percentage DESC;

SELECT
    COUNT(*) AS Total_Records,
    SUM(Stockout_Flag) AS Total_Stockout_Records,
    ROUND(
        SUM(Stockout_Flag) * 100.0 / COUNT(*),
        2
    ) AS Stockout_Percentage
FROM smart_supply_chain_cleaned1;

SELECT
    Region,
    COUNT(*) AS Total_Records,
    SUM(Stockout_Flag) AS Stockout_Records,
    ROUND(
        SUM(Stockout_Flag) * 100.0 / COUNT(*),
        2
    ) AS Stockout_Percentage
FROM smart_supply_chain_cleaned1
GROUP BY Region
ORDER BY Stockout_Percentage DESC;

SELECT
    Warehouse_ID,
    COUNT(*) AS Total_Records,
    SUM(Stockout_Flag) AS Stockout_Records,
    ROUND(
        SUM(Stockout_Flag) * 100.0 / COUNT(*),
        2
    ) AS Stockout_Percentage
FROM smart_supply_chain_cleaned1
GROUP BY Warehouse_ID
ORDER BY Stockout_Percentage DESC;

SELECT
    ROUND(SUM(Units_Sold * Unit_Price), 2) AS Total_Revenue,
    ROUND(SUM(Units_Sold * Unit_Cost), 2) AS Total_Product_Cost,
    ROUND(SUM(Units_Sold * (Unit_Price - Unit_Cost)), 2) AS Estimated_Gross_Profit,
    ROUND(
        SUM(Units_Sold * (Unit_Price - Unit_Cost))
        / SUM(Units_Sold * Unit_Price) * 100,
        2
    ) AS Gross_Profit_Margin_Percentage
FROM smart_supply_chain_cleaned1;

SELECT
    Region,
    ROUND(SUM(Units_Sold * Unit_Price), 2) AS Total_Revenue,
    ROUND(SUM(Units_Sold * (Unit_Price - Unit_Cost)), 2) AS Estimated_Gross_Profit
FROM smart_supply_chain_cleaned1
GROUP BY Region
ORDER BY Total_Revenue DESC;

SELECT
    MONTH(Date) AS Month_Number,
    MONTHNAME(Date) AS Month_Name,
    ROUND(SUM(Units_Sold * Unit_Price), 2) AS Monthly_Revenue,
    ROUND(SUM(Units_Sold * (Unit_Price - Unit_Cost)), 2) AS Monthly_Gross_Profit
FROM smart_supply_chain_cleaned1
GROUP BY MONTH(Date), MONTHNAME(Date)
ORDER BY Month_Number;

