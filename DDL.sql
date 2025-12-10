create database 2504C1
use 2504C1
-- DDL COMMANDS
-- Table Create
create table Orders(orderId int,customerName char(15), Order_Date date
);
-- Alter Commands
-- Using Alter Command to Add new Column
Alter Table Orders Add Order_Status varchar(225);
-- Using Alter Command to Modify Column
Alter table Orders Modify Order_Status Char(20);
-- Using Alter Command to drop Column
Alter table Orders drop column Order_status

-- Drop Table
drop table Orders 
-- view Table
select * from Cust_Orders
-- Tbale Rename
Rename table Orders to Cust_Orders

