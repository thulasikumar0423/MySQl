use cts_db;
DELIMITER //

CREATE PROCEDURE getEmployeeDetails(IN Eemp_id INT)
BEGIN
    SELECT employee_id,
           first_name,
           last_name,
           department,
           salary,
           hire_date
    FROM employees1
    WHERE employee_id = Eemp_id;
END//

DELIMITER ;
CALL getEmployeeDetails(5);


DELIMITER //
create procedure getEmployeeNmae(in empid int , out emp_name varchar(20))
begin
	 select first_name into emp_name
     from employees1
     where employee_id = empid;
     
end//
DELIMITER ;     

call getEmployeeNmae(2,@first_name);
select @first_name;
select * from employees1;

set @output_name='';
call getEmployeeNmae(3,@output_name);
select @output_name;


-- User defined function 

DELIMITER //
create function CalcuateRectangleArea(length float , width float)
returns float
deterministic 
begin 
   return length * width;
END //

DELIMITER ;

select CalculateRectangleArea(5.5,2.3) as area;

-- A deterministic function always returns the same results if given the same input values