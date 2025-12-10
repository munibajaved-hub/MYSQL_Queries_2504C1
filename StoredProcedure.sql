Select SQRT(25);
Select POW(3,2)
Select MOD(10,3);
select CONCAT('i','like','Programming')
select LCASE('MYSQL')
select ASCII('A')
select LEFT('Coding is fun',4)

-- Custom Procedure
use 2504C1
select * from Employee


DELIMITER //
CREATE PROCEDURE EmployeePosition(In pos VARCHAR(50))
BEGIN
    SELECT * FROM Employee 
    WHERE Position = pos;
END //
DELIMITER ;

drop procedure EmployeePosition
CALL EmployeePosition('Manager');

- Input Procedure


DELIMITER //
CREATE PROCEDURE EmployeeId(IN Empid int)
begin
	select * from employee where EmployeeID = Empid;
end //
DELIMITER ;

CALL EmployeeId(1006)





