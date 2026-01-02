use cts_db;

CREATE TABLE employees (

    emp_id INT PRIMARY KEY,

    emp_name VARCHAR(50),

    department VARCHAR(50),

    salary INT,

    manager_id INT

);

 
INSERT INTO employees VALUES

(1, 'Arun', 'IT', 70000, NULL),

(2, 'Meena', 'IT', 60000, 1),

(3, 'Ravi', 'HR', 50000, NULL),

(4, 'Priya', 'HR', 45000, 3),

(5, 'Kiran', 'Finance', 65000, NULL),

(6, 'Suma', 'Finance', 55000, 5);

select emp_name, salary from employees where salary >(select Avg(salary) from employees);
SELECT emp_name, department, salary
FROM employees e1
WHERE salary = (
    SELECT MAX(salary)
    FROM employees e2
    WHERE e1.department = e2.department
);

-- scaler functions operate on a single value and return on a single value 
select ucase("Hello World") as upperCase_String;
select lcase("Hello World") as lowercase_String;

select mid("Hello World",4,8) as sub_string;

select length("Hello World") as String_length;

select round(1560.4444,2) as round_value;

--
select now()  as currentDateTime;
select format(1234.1234,2) as format_number;
