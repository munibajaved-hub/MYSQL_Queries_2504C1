
use 2504C1
CREATE TABLE Department (
    DID VARCHAR(50),
    Dname VARCHAR(50),
    Location VARCHAR(50),
    PRIMARY KEY (DID)
);

INSERT INTO Department (DID, Dname, Location) VALUES
('3001', 'Finance', 'Washington'),
('3002', 'HR', 'Texas'),
('3003', 'Account', 'Texas'),
('3004', 'Sales', 'Ohio'),
('3005', 'Marketing', 'Delhi'),
('3006', 'HR', 'California');

CREATE TABLE Employee (
    EmployeeID VARCHAR(50),
    Name VARCHAR(50),
    Position VARCHAR(50),
    Salary INT(15),
    Dept VARCHAR(50),
    PRIMARY KEY (EmployeeID),
    FOREIGN KEY (Dept) REFERENCES Department(DID)
);
INSERT INTO Employee (EmployeeID, Name, Position, Salary, Dept) VALUES
('1001', 'Pete', 'Clerk', 1000, '3002'),
('1002', 'David', 'Manager', 2500, '3002'),
('1003', 'Michael', 'Salesman', 800, '3001'),
('1004', 'Ruby', 'Clerk', 1500, '3003'),
('1005', 'Clint', 'Salesman', 2750, '3006'),
('1006', 'Julie', 'Manager', 3000, '3004'),
('1007', 'Julie', 'Clerk', 3200, '3003'),
('1008', 'Smith', 'Clerk', 1200, '3004');


select * from Department
select * from Employee

select Name from Employee where Dept IN (select DID from Department where Location = 'TEXAS');

-- INSERT STATEMNT
Create Table EmployeeINOHIO(
EmployeeID varchar(50),
Name Varchar(50),
Position varchar(50),
Salary int(15),
PRIMARY KEY(EmployeeID)
);

Insert into EmployeeINOHIO
select EmployeeID,Name,Position,Salary from Employee where Dept IN(
select DID from Department where Location = 'Ohio')

select * from EmployeeINOHIO;

-- Update statment
update Employee Set Salary = Salary + Salary * 0.1 where Dept = (
select DID from Department where Location = 'California'
)
-- Delete Statment
Delete from Employee where Dept = (Select DID from Department where DName = 'Finance')

select * from Department
select * from Employee;





