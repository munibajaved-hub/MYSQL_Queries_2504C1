use joinQuery

create table Employee(EmployeeID int primary key,
EmpName varchar(225), Location varchar(225)); 

create table Manager(ManagerID int Primary Key, 
EmpID int,
LOcation Varchar(225),
foreign key (EmpID) references Employee(EmployeeID)
);
insert into Employee(EmployeeID,EmpName,Location)values(1001,'Paul','Berlin'),
(1002,'Michael','Hamburg'),(1003,'Saren','Cologne')

insert into Manager(ManagerID,EmpID,LOcation)values(2001,1002,'Hamburg'),
(2002,1001,'Munich'),(2003,1003,'Berlin')

insert into Manager(ManagerID,EmpID,LOcation)values(2004,1002,'Hamburg');
select * from Employee
select * from Manager

select Location from Employee
Union
select Location from  Manager
