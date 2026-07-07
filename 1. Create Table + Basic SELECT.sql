-- Create a simple Students table
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Grade VARCHAR(5)
);

-- Insert sample records
INSERT INTO Students VALUES (1, 'Alice', 14, 'A');
INSERT INTO Students VALUES (2, 'Bob', 15, 'B');
INSERT INTO Students VALUES (3, 'Charlie', 14, 'A');

-- Fetch all records
SELECT * FROM Students;

-- Fetch records with WHERE clause
SELECT * FROM Students WHERE Grade = 'A';
