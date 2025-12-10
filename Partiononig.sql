use 2504C1
drop table orders

create table orders(
	Order_ID int,
    Order_Date Date,
    Customer_Name varchar(100),
    Customer_City varchar(100),
    Order_Amount int
)
PARTITION BY RANGE (year(Order_Date))(
PARTITION p0 VALUES LESS THAN (2019),
PARTITION p1 VALUES LESS THAN (2020),
PARTITION p2 VALUES LESS THAN (2021),
PARTITION p3 VALUES LESS THAN (2022)
);
insert into orders values(101,'2021-12-19','Mark','Sydney',15800);
insert into orders values(102,'2021-12-09','Steve','Brisbane',50000);
insert into orders values(103,'2020-10-12','Mathew','Brisbane',22345);
insert into orders values(104,'2020-11-12','Smith','Adelaide',13455);
insert into orders values(105,'2019-11-12','Adam','Canberra',14233);
insert into orders values(106,'2019-05-02','Stewart','Melbourne',12344);


SELECT table_Name,partition_name, table_rows,AVG_ROW_LENGTH,DATA_LENGTH
FROM information_schema.partitions
WHERE table_name = 'orders';


CREATE TABLE students(
  id INT,
  dept VARCHAR(20)
)
PARTITION BY LIST COLUMNS(dept)(
  PARTITION p1 VALUES IN ('CS'),
  PARTITION p2 VALUES IN ('IT'),
  PARTITION p3 VALUES IN ('BBA')
);
INSERT INTO students VALUES (1, 'CS');
INSERT INTO students VALUES (2, 'IT');
INSERT INTO students VALUES (3, 'BBA');
SELECT * FROM students;

SELECT partition_name, table_rows
FROM information_schema.partitions
WHERE table_name = 'students';
