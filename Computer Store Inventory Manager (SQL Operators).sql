-- Create Product table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Price DECIMAL(10,2),
    Quantity INT
);

-- Insert sample records
INSERT INTO Products VALUES (1, 'Laptop', 800.00, 10);
INSERT INTO Products VALUES (2, 'Mouse', 20.00, 50);
INSERT INTO Products VALUES (3, 'Keyboard', 30.00, 40);

-- Filter products with conditions
SELECT * FROM Products WHERE Price > 50;

-- Search product names with patterns
SELECT * FROM Products WHERE ProductName LIKE '%top%';

-- Find lowest and highest prices
SELECT MIN(Price) AS LowestPrice, MAX(Price) AS HighestPrice FROM Products;

-- Update a product record
UPDATE Products SET Quantity = 45 WHERE ProductID = 3;

-- Delete a record safely
DELETE FROM Products WHERE ProductID = 2;
