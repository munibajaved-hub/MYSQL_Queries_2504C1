Use 2504c1
-- DML
-- Select 
select * from Orders
select customerName,Order_Date from Orders
-- Insert Data into Table
insert into Orders(orderId,customerName,Order_Date,Order_Status)values(101,'Ali','01-02-2025','Pending');
insert into Orders(orderId,customerName,Order_Date,Order_Status)values(102,'Ahmed','2025-11-19','Pending');
insert into Orders(orderId,customerName,Order_Date,Order_Status)values(103,'Sana','2025-10-15','Approved');
insert into Orders(orderId,customerName,Order_Date,Order_Status)values(104,'SArah','2025-9-12','Pending');

insert into Orders(orderId,customerName,Order_Date,Order_Status)values
(106,'Sadia','2025-8-13','Pending'),
(107,'Farha','2025-10-18','Approved'),
(108,'Fahad','2025-10-15','Pending');


-- Update Command
update Orders set customerName = "Sajid" where OrderId = 106;

update Orders set Order_Status = 'Approved' where OrderId = 104;

-- Delete Row
delete from Orders where OrderId = 107; 

truncate table Orders;



