CREATE TABLE Employee
(
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    ManagerID INT
);

INSERT INTO Employee VALUES
(101, 'Arun', NULL),
(102, 'Bala', 101),
(103, 'Charan', 101),
(104, 'David', 102),
(105, 'Kumar', 102);

SELECT * FROM Employee;

SELECT
    E.EmpID,
    E.EmpName AS Employee,
    M.EmpName AS Manager
FROM Employee E
INNER JOIN Employee M
ON E.ManagerID = M.EmpID;