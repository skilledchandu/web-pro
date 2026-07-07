-- Create Activities table
CREATE TABLE Activities (
    ActivityID INT PRIMARY KEY,
    ActivityName VARCHAR(50),
    Type VARCHAR(30),
    Participants INT
);

-- Insert sample records
INSERT INTO Activities VALUES (1, 'Yoga', 'Health', 20);
INSERT INTO Activities VALUES (2, 'Dance', 'Art', 15);
INSERT INTO Activities VALUES (3, 'Painting', 'Art', 10);

-- Sort activities
SELECT * FROM Activities ORDER BY Participants DESC;

-- Show selected results
SELECT * FROM Activities WHERE Type = 'Art';

-- Group activities by type
SELECT Type, COUNT(*) AS TotalActivities FROM Activities GROUP BY Type;

-- Calculate totals and averages
SELECT Type, SUM(Participants) AS TotalParticipants, AVG(Participants) AS AvgParticipants
FROM Activities
GROUP BY Type;

-- Filter grouped results using HAVING
SELECT Type, SUM(Participants) AS TotalParticipants
FROM Activities
GROUP BY Type
HAVING SUM(Participants) > 20;
