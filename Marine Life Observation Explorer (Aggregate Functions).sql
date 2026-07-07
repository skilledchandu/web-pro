-- Create Marine Observations table
CREATE TABLE MarineObservations (
    ObservationID INT PRIMARY KEY,
    AnimalGroup VARCHAR(50),
    EstimatedWeight DECIMAL(10,2),
    Depth INT
);

-- Insert sample records
INSERT INTO MarineObservations VALUES (1, 'Fish', 2.5, 30);
INSERT INTO MarineObservations VALUES (2, 'Whale', 1500.0, 200);
INSERT INTO MarineObservations VALUES (3, 'Shark', 500.0, 150);

-- Find unique animal groups
SELECT DISTINCT AnimalGroup FROM MarineObservations;

-- Count selected observations
SELECT COUNT(*) AS TotalObservations FROM MarineObservations WHERE Depth > 100;

-- Calculate total estimated weight and average depth
SELECT SUM(EstimatedWeight) AS TotalWeight, AVG(Depth) AS AverageDepth FROM MarineObservations;

-- Combine aggregate results in one query
SELECT AnimalGroup, COUNT(*) AS CountGroup, AVG(Depth) AS AvgDepth
FROM MarineObservations
GROUP BY AnimalGroup;
