use CTS_db;

create table b_employee(emp_id int , emp_name varchar(20), dept_id int , emp_dept varchar(20), emp_address varchar(20));
INSERT INTO b_employee VALUES
(101, 'Thulasi', 10, 'IT', 'Chennai'),
(102, 'Rahul',   10, 'IT', 'Bangalore'),
(103, 'Swetha',  20, 'HR', 'Hyderabad'),
(104, 'Kumar',   20, 'HR', 'Pune'),
(105, 'Anita',   10, 'IT', 'Delhi');


CREATE TABLE a_employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(20),
    dept_id INT,
    emp_address VARCHAR(20)
);
INSERT INTO a_employee VALUES
(1, 'Thulasi', 20, 'Chennai'),
(2, 'Swetha', 10, 'Bangalore');


CREATE TABLE department (
    dept_id INT PRIMARY KEY,
    emp_dept VARCHAR(20)
);
INSERT INTO department VALUES
(10, 'HR'),
(20, 'IT');


