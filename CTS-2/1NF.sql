create database cts;
use cts;
create table b_student(stu_id int primary key , stu_name varchar(20), game varchar(20), stu_dept varchar(20));

insert into b_student values (101,'Thulasi','Cricket/kabaddi','Cse') ,
 (102,'Swetha','TableTennis','Cse-Ds') ,
 (103,'Srikar','Cricket/kabaddi','Cse-AI') ; 
 
 create table a_1nf_student(stu_id int , stu_name varchar(20), game varchar(20), stu_dept varchar(20),  primary key(stu_id, game));
 
insert into a_1nf_student values (101,'Thulasi','Cricket','Cse') ,(101,'Thulasi','kabaddi','Cse'),
 (102,'Swetha','TableTennis','Cse-Ds') ,
 (103,'Srikar','Cricket/kabaddi','Cse-AI'), (103,'Srikar','kabaddi','Cse-AI') ; 