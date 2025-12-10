create database joinQuery
use joinQuery
CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Country VARCHAR(50),
    Age INT,
    Gender CHAR(15)
);
INSERT INTO Customer (CustomerID, FirstName, LastName, Country, Age, Gender) VALUES
(214431, 'Jack', 'Swanson', 'Germany', 34, 'Male'),
(956437, 'Joe', 'Voight', 'France', 22, 'Female'),
(111278, 'Christian', 'Gale', 'Italy', 19, 'Male'),
(897867, 'Karl', 'Davis', 'Switzerland', 22, 'Male'),
(789023, 'Berry', 'Chase', 'Netherlands', 24, 'Female');

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustID INT,
    Status VARCHAR(20),
    Amount INT,
    FOREIGN KEY (CustID) REFERENCES Customer(CustomerID)
);

INSERT INTO Orders (OrderID, CustID, Status, Amount) VALUES
(567834, 214431, 'Paid', 10000),
(113425, 956437, 'Unpaid', 6780),
(999982, 789023, 'Paid', 4500),
(453110, 897867, 'Paid', 2300);
INSERT INTO Orders (OrderID, Status, Amount) VALUES(453111,'Paid', 2300);

select * from Customer
select * from Orders
-- Join
select * from Customer Join Orders on Customer.CustomerId = Orders.CustId;
-- Sub Query With JOINS
Select * from 
(select FirstName,LastName,OrderId,Amount from Customer join Orders on Customer.CustomerId = Orders.CustID) 
AS MORE_THAN_5000 where Amount > 5000;
-- INNER JOIN
select FirstName,LastName, Age,OrderID,Amount,Status from Customer Inner join Orders 
on Customer.CustomerId = Orders.CustID;
-- Left JOIN
select FirstName,LastName, Age,OrderID,Amount,Status from Customer left join Orders 
on Customer.CustomerId = Orders.CustID;
-- Right JOIN
select FirstName,LastName, Age,OrderID,Amount,Status from Customer right join Orders 
on Customer.CustomerId = Orders.CustID;

-- delete joins
delete customer,Orders from customer inner join Orders on customer.CustomerID = Orders.CustID 
where Customer.CustomerID = 956437;
