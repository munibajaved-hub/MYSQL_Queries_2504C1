use 2504C1
CREATE TABLE Employee (
    EmpId INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    Age INT NOT NULL,
    City VARCHAR(50),
    Salary DECIMAL(10,2)
);
-- Insert 10 sample records
INSERT INTO Employee (FirstName, LastName, Email, Age, City, Salary) VALUES
('Ali', 'Khan', 'ali.khan@example.com', 28, 'Karachi', 50000.00),
('Sara', 'Ahmed', 'sara.ahmed@example.com', 32, 'Lahore', 45000.00),
('Bilal', 'Hussain', 'bilal.hussain@example.com', 26, 'Islamabad', 47000.00),
('Ayesha', 'Shah', 'ayesha.shah@example.com', 30, 'Karachi', 52000.00),
('Hassan', 'Raza', 'hassan.raza@example.com', 35, 'Lahore', 48000.00),
('Maria', 'Khalid', 'maria.khalid@example.com', 29, 'Islamabad', 46000.00),
('Usman', 'Iqbal', 'usman.iqbal@example.com', 31, 'Karachi', 49000.00),
('Fatima', 'Saeed', 'fatima.saeed@example.com', 27, 'Lahore', 51000.00),
('Omar', 'Farooq', 'omar.farooq@example.com', 33, 'Islamabad', 47000.00),
('Noor', 'Bashir', 'noor.bashir@example.com', 25, 'Karachi', 45000.00);
-- * All Employee record
select * from Employee
-- Where Clause
select * from Employee where EmpID = 4;
select FirstName,Email,city from Employee where city = 'Karachi';
-- And Operator
select * from Employee where city  = 'Islamabad' And Salary > 46000;
-- Or Operator
select * from Employee where city  = 'Islamabad' Or Salary > 46000;
-- And and Or Comibnation
select * from Employee where Salary > 45000 AND (city = 'Karachi' or city = 'Lahore');
-- like operator
select * from Employee where FirstName like 'A%'
-- another example with like op
select * from Employee where City like '_a%';
select * from Employee where City like '%ma%';
select * from Employee where City like '__r%';

-- IN Operator
select * from Employee where city IN ('Karachi','Islamabad');
-- Between Operator
select * from Employee where Salary between  35000 And 48000;
-- Distinct Clause With Single Expression
select distinct City from Employee;

