-- Create a generic table
CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Quantity INT,
    Price DECIMAL(10,2)
);

-- Insert sample records
INSERT INTO Sales VALUES (1, 'Laptop', 2, 800.00);
INSERT INTO Sales VALUES (2, 'Mouse', 5, 20.00);
INSERT INTO Sales VALUES (3, 'Keyboard', 3, 30.00);

-- Manipulating data
UPDATE Sales SET Quantity = 4 WHERE SaleID = 3;

-- Sorting
SELECT * FROM Sales ORDER BY Price DESC;

-- Filtering
SELECT * FROM Sales WHERE Quantity > 2;

-- Analysis with aggregates
SELECT ProductName, SUM(Quantity) AS TotalSold, AVG(Price) AS AvgPrice
FROM Sales
GROUP BY ProductName;
