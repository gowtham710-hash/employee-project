CREATE DATABASE DEPARTMENTS;

CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);

--Employee table

CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    DeptID INT,
    Position VARCHAR(50),
    HireDate DATE,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

--payroll table

CREATE TABLE Payroll (
    PayrollID INT PRIMARY KEY,
    EmpID INT,
    BasicSalary DECIMAL(10,2),
    Allowance DECIMAL(10,2),
    Deductions DECIMAL(10,2),
    PayMonth VARCHAR(20),
    FOREIGN KEY (EmpID) REFERENCES Employees(EmpID)
);

INSERT INTO Departments VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance');

--Employee values

INSERT INTO Employees VALUES
(101, 'Gowtham', 1, 'HR Manager', '2021-04-12'),
(102, 'sathi', 1, 'Recruiter', '2022-06-15'),
(103, 'Manoj', 2, 'Software Engineer', '2021-01-20'),
(104, 'Rahul', 2, 'System Analyst', '2023-02-10'),
(105, 'Nandha', 2, 'QA Engineer', '2023-07-01'),
(106, 'Naveen', 3, 'Accountant', '2022-03-18'),
(107, 'Rithish', 3, 'Financial Analyst', '2021-08-09'),
(108, 'Gokul', 1, 'HR Assistant', '2024-01-05'),
(109, 'Shyam', 2, 'DevOps Engineer', '2023-09-25'),
(110, 'Ramesh', 3, 'Auditor', '2022-12-01');

-- payroll values

INSERT INTO Payroll VALUES
(1, 101, 7000, 800, 200, 'October 2025'),
(2, 102, 5000, 500, 100, 'October 2025'),
(3, 103, 8500, 1000, 300, 'October 2025'),
(4, 104, 7800, 900, 250, 'October 2025'),
(5, 105, 6000, 700, 150, 'October 2025'),
(6, 106, 5500, 400, 100, 'October 2025'),
(7, 107, 7200, 800, 200, 'October 2025'),
(8, 108, 4800, 300, 100, 'October 2025'),
(9, 109, 9000, 1200, 400, 'October 2025'),
(10, 110, 6400, 500, 150, 'October 2025');

--Monthly salary summary

SELECT E.EmpID,E.EmpName,P.PayMonth,P.BasicSalary,P.Allowance,P.Deductions,(P.BasicSalary + P.Allowance - P.Deductions) AS NetSalary
FROM Employees E
JOIN Payroll P ON E.EmpID = P.EmpID
WHERE P.PayMonth = 'October 2025';

-- Department wise avg pay

SELECT D.DeptName,AVG(P.BasicSalary + P.Allowance - P.Deductions) AS AvgNetSalary
FROM Employees E
JOIN Departments D ON E.DeptID = D.DeptID
JOIN Payroll P ON E.EmpID = P.EmpID
WHERE P.PayMonth = 'October 2025'
GROUP BY D.DeptName;

-- Highest salary

SELECT TOP 1 E.EmpName,D.DeptName,(P.BasicSalary + P.Allowance - P.Deductions) AS NetSalary
FROM Employees E
JOIN Departments D ON E.DeptID = D.DeptID
JOIN Payroll P ON E.EmpID = P.EmpID
WHERE P.PayMonth = 'October 2025'
ORDER BY NetSalary DESC;

-- Lowest salary

SELECT TOP 1 E.EmpName,D.DeptName,(P.BasicSalary + P.Allowance - P.Deductions) AS NetSalary
FROM Employees E
JOIN Departments D ON E.DeptID = D.DeptID
JOIN Payroll P ON E.EmpID = P.EmpID
WHERE P.PayMonth = 'October 2025'
ORDER BY NetSalary ASC;