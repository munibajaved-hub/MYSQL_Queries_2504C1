Use 2504C1
create table Person(PersonId int Primary key,
PerName Varchar(225),
Age int);

create table POrder(
OrderId int primary key,
order_Num int not null, 
PersId int, 
Foreign key(PersId) References  Person(PersonId));

insert into Person(PersonId,PerName,Age) values(101,'Ahmed',25);
insert into Person(PersonId,PerName,Age) values(102,'Fahad',26);
insert into Person(PersonId,PerName,Age) values(103,'SAna',27);

insert into POrder(OrderId,order_Num,PersId)values(201,1012,101);
insert into POrder(OrderId,order_Num,PersId)values(202,1013,101);  

select * from Person
select * from Porder


