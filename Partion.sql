use 2504c1
drop table orders
CREATE TABLE orders (
   id INT,
   amount INT,
   order_date DATE
)
PARTITION BY RANGE (YEAR(order_date)) (
   PARTITION p1 VALUES LESS THAN (2020),
   PARTITION p2 VALUES LESS THAN (2021),
   PARTITION p3 VALUES LESS THAN (2022)
);
INSERT INTO orders VALUES (1, 1000, '2019-02-11');
INSERT INTO orders VALUES (2, 3000, '2020-05-10');
INSERT INTO orders VALUES (3, 5000, '2021-07-22');

select * from orders

SELECT partition_name, table_rows 
FROM information_schema.partitions
WHERE table_name = 'orders';

CREATE TABLE students (
   id INT,
   name VARCHAR(50),
   city VARCHAR(50)
)
PARTITION BY LIST COLUMNS(city) (
   PARTITION pK VALUES IN ('Karachi'),
   PARTITION pL VALUES IN ('Lahore'),
   PARTITION pI VALUES IN ('Islamabad')
);
INSERT INTO students VALUES (1,'Ali','Karachi');
INSERT INTO students VALUES (2,'Sara','Lahore');
INSERT INTO students VALUES (3,'Bilal','Islamabad');
INSERT INTO students VALUES (4,'Ahmed','Islamabad');


SELECT partition_name, table_rows 
FROM information_schema.partitions
WHERE table_name = 'students';


EXPLAIN SELECT * FROM students 
ANALYZE TABLE students;

select * from students limit 2

show engines