use 2504C1
-- NUll or Not Null Constraint
create table customer(custId int not null,custName varchar(225),Department varchar(225));
insert into customer(custId,custName,Department)values(101,'Ahmed','IT');
insert into customer(custName,Department)values('Sana','HR');
select * from customer

-- Primary key Constraint
create table Student(StudId int Primary key,StudName varchar(225),Subjects varchar(225));
insert into Student(StudId,StudName,Subjects)values(201,'Sana','English');
insert into Student(StudId,StudName,Subjects)values(202,'Fahad','Math');
select * from Student 

-- Default Constraint
create table Product(ProdId int Primary Key,ProdName varchar(225), ProdDate date default CURDATE())
insert into Product(ProdId,ProdName,ProdDate) values(101,'Laptop','2025-8-12');
insert into Product(ProdId,ProdName) values(102,'Mobile');
select * from Product

