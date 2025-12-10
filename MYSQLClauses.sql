use 2504C1
select * from employee
select * from employee order by Name ASC;
-- Aggregate Functions
select count(Name) as EmployeeNameCount from employee where Name like 'J%'
select sum(Salary) as SumofSalary from employee where Salary > 1500
-- Group By Clause
CREATE TABLE customers (
  custID INT PRIMARY KEY,
  custName VARCHAR(50),
  Education VARCHAR(20),
  Salary INT,
  Age INT,
  phone VARCHAR(20),
  city VARCHAR(50)
);
INSERT INTO customers VALUES
(500, 'Ahmed', 'inter', 20000, 22, '3350987654', 'Karachi'),
(501, 'Fahad', 'Graduate', 30000, 25, '3345673218', 'Lahore'),
(502, 'Sajid', 'inter', 22000, 23, '3224569032', 'Islamabad'),
(503, 'Saad', 'Master', 40000, 29, '3317865043', 'Karachi'),
(504, 'Zaid', 'Graduate', 25000, 24, '3335643908', 'Lahore'),
(508, 'Zahid', 'inter', 25000, 22, '3340981235', 'Islamabad');
select * from customers
-- Group By Single Column
select COALESCE(Education,'SubTotal') as Education, sum(Salary) from customers group by Education with rollup
--GROUP BY MULTIPLE COLUMN
select Education,Age,count(city) from customers group by Education,Age

select * from orders

select COALESCE(order_date, 'GRAND TOTAL') AS 
order_Date,sum(orderId) as "Total orders" from Orders Group by order_Date with rollup

-- Having Clause
select  Education, sum(Salary) from customers group by Education having sum(salary) > 50000



desc customers

create index idx1 on customers(CustID)


select * from customers
