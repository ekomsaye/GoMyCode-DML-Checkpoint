-- =============================================
-- DML Checkpoint: Insert, Update, Delete
-- Employee Participation Information System
-- Microsoft SQL Server
-- =============================================

-- IMPORTANT: Run these in order!
-- Use the database created in DDL-Checkpoint
USE  CompanyCheckPoint;

-- 1. Insert Departments
INSERT INTO Department (Num_S, Label, Manager_Name)
VALUES 
    (1, 'IT', 'Alice Johnson'),
    (2, 'HR', 'Bob Smith'),
    (3, 'Marketing', 'Clara Bennett');

-- 2. Insert Employees
INSERT INTO Employee (Num_E, Name, Position, Salary, Department_Num_S)
VALUES 
    (101, 'John Doe',     'Developer',     60000.00, 1),
    (102, 'Jane Smith',   'Analyst',       55000.00, 2),
    (103, 'Mike Brown',   'Designer',      50000.00, 3),
    (104, 'Sarah Johnson','Data Scientist', 70000.00, 1),
    (105, 'Emma Wilson',  'HR Specialist', 52000.00, 2);

-- 3. Insert Projects
INSERT INTO Project (Num_P, Title, Start_Date, End_Date, Department_Num_S)
VALUES 
    (201, 'Website Redesign',       '2024-01-15', '2024-06-30', 1),
    (202, 'Employee Onboarding',    '2024-03-01', '2024-09-01', 2),
    (203, 'Market Research',        '2024-02-01', '2024-07-31', 3),
    (204, 'IT Infrastructure Setup','2024-04-01', '2024-12-31', 1);

-- 4. Insert Employee_Project (participation + roles)
INSERT INTO Employee_Project (Employee_Num_E, Project_Num_P, Role)
VALUES 
    (101, 201, 'Frontend Developer'),
    (104, 201, 'Backend Developer'),
    (102, 202, 'Trainer'),
    (105, 202, 'Coordinator'),
    (103, 203, 'Research Lead'),
    (101, 204, 'Network Specialist');

-- =============================================
-- 2. Update Record
-- Change role of employee 101 on project 201 to "Full Stack Developer"
-- =============================================
UPDATE Employee_Project
SET Role = 'Full Stack Developer'
WHERE Employee_Num_E = 101 
  AND Project_Num_P = 201;

-- =============================================
-- 3. Delete Record
-- Delete employee 103 (Mike Brown)
-- Because of ON DELETE CASCADE on Employee_Project → Employee,
-- his participation record (project 203) will be automatically removed
-- =============================================

DELETE FROM Employee_Project
WHERE Employee_Num_E = 103;

DELETE FROM Employee
WHERE Num_E=103;

-- =============================================
-- Verification Queries (run these to check results – include in submission)
-- =============================================

-- Check all departments
SELECT * FROM Department;

-- Check all employees (should have 4 left after delete)
SELECT * FROM Employee;

-- Check projects
SELECT * FROM Project;

-- Check assignments 
SELECT ep.*, e.Name, p.Title
FROM Employee_Project ep
JOIN Employee e ON ep.Employee_Num_E = e.Num_E
JOIN Project   p ON ep.Project_Num_P = p.Num_P
ORDER BY ep.Employee_Num_E, ep.Project_Num_P;

-- Optional: Confirm the updated role
SELECT * FROM Employee_Project WHERE Employee_Num_E = 101 AND Project_Num_P = 201;
 