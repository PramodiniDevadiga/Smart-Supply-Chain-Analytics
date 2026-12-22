-- SMART SUPPLY CHAIN & INVENTORY ANALYTICS
-- SQL PROJECT VALIDATION

USE smart_supply_chain;

-- 1. Check total records
SELECT COUNT(*) AS Total_Records
FROM smart_supply_chain_cleaned1;

-- 2. Check date range
SELECT
    MIN(Date) AS Start_Date,
    MAX(Date) AS End_Date
FROM smart_supply_chain_cleaned1;

-- 3. Check total products
SELECT COUNT(DISTINCT SKU_ID) AS Total_SKUs
FROM smart_supply_chain_cleaned1;

-- 4. Check total warehouses
SELECT COUNT(DISTINCT Warehouse_ID) AS Total_Warehouses
FROM smart_supply_chain_cleaned1;

-- 5. Check total suppliers
SELECT COUNT(DISTINCT Supplier_ID) AS Total_Suppliers
FROM smart_supply_chain_cleaned1;

-- 6. Check regions
SELECT DISTINCT Region
FROM smart_supply_chain_cleaned1;