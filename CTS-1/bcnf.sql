create database CTS_db;
use CTS_db;
CREATE TABLE Student_Course (
    student_id INT,
    course VARCHAR(20),
    instructor VARCHAR(20),
    PRIMARY KEY (student_id, course)
);
INSERT INTO Student_Course VALUES
(1, 'DBMS', 'Ravi'),
(2, 'DBMS', 'Ravi'),
(3, 'OS',   'Kumar'),
(4, 'OS',   'Kumar');

CREATE TABLE Instructor_Course (
    instructor VARCHAR(20) PRIMARY KEY,
    course VARCHAR(20)
);
INSERT INTO Instructor_Course VALUES
('Ravi', 'DBMS'),
('Kumar', 'OS');

CREATE TABLE Student_Instructor (
    student_id INT PRIMARY KEY,
    instructor VARCHAR(20)
);
INSERT INTO Student_Instructor VALUES
(1, 'Ravi'),
(2, 'Ravi'),
(3, 'Kumar'),
(4, 'Kumar');

select * from Student_Course;
