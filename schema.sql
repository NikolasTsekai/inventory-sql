-- DATABASE SCHEMA FOR WAREHOUSE MANAGEMENT SYSTEM (MES MODULE)

-- 1. Create Product Master Data Table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Category VARCHAR(50),
    UnitCost DECIMAL(10, 2)
);

-- 2. Create Inventory/Stock Table
CREATE TABLE Inventory (
    StockID INT PRIMARY KEY,
    ProductID INT,
    Quantity INT DEFAULT 0,
    WarehouseLocation VARCHAR(20),
    LastUpdated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- 3. Operational Query: Identify Low-Stock Items for Reordering
-- This query helps the production team avoid shortages.
SELECT p.ProductName, i.Quantity, i.WarehouseLocation
FROM Products p
JOIN Inventory i ON p.ProductID = i.ProductID
WHERE i.Quantity < 50
ORDER BY i.Quantity ASC;
