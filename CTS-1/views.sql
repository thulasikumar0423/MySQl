use cts_db;


create table employees1(
        employee_id int auto_increment key,
        first_name varchar(20),
        last_name varchar(20),
        department varchar(20),
        salary decimal(10,2),
        hire_date date
);

INSERT INTO employees1
(first_name, last_name, department, salary, hire_date)
VALUES
('Arun',   'Kumar',   'HR',        35000.00, '2022-03-15'),
('Divya',  'Sharma',  'Finance',   48000.50, '2021-07-10'),
('Ravi',   'Prasad',  'IT',        60000.00, '2020-11-01'),
('Sneha',  'Iyer',    'Marketing', 42000.75, '2023-01-25'),
('Karthik','Rajan',   'IT',        75000.00, '2019-06-18'),
('Meena',  'Nair',    'HR',        39000.00, '2022-09-05'),
('Ajay',   'Verma',   'Sales',     52000.00, '2021-04-12');

create view sales_department as
select employee_id, first_name, last_name,salary
from employees1
where department ='sales';

INSERT INTO employees1
(first_name, last_name, department, salary, hire_date)
VALUES
('Ajay',   'Verma',   'Sales', 52000.00, '2021-04-12'),
('Neha',   'Singh',   'Sales', 48000.00, '2022-08-19'),
('Rahul',  'Mehta',   'Sales', 61000.00, '2020-12-05');

select * from sales_department;
select * from employees1;