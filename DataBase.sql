DROP DATABASE IF EXISTS ubs_training;

DROP USER IF EXISTS 'ubs_intern'@'localhost';
CREATE USER 'ubs_intern'@'localhost' IDENTIFIED BY 'StrongPass123!';

CREATE DATABASE ubs_training;
GRANT ALL PRIVILEGES ON ubs_training.* TO 'ubs_intern'@'localhost';
FLUSH PRIVILEGES;

USE ubs_training;

CREATE table student (
ID INT auto_increment Primary key,
name varchar(50) not Null,
email varchar(100) not Null,
created_at datetime DEFAULT NOW()
);

CREATE table courses (
ID INT auto_increment Primary key,
title varchar(50) not Null,
code varchar(100) not Null unique
);

CREATE table enrollments (
ID INT auto_increment Primary key,
student_id INT not null,
course_id INT not null,
grade INT ,
enrolled_at datetime DEFAULT NOW(),
foreign key (student_id) REFERENCES student(ID),
foreign key (course_id) REFERENCES courses(ID)
);

INSERT INTO student (name , email ) VALUES ('Malak' , 'malakmoqbel18@gmail.com'),('Hala' , 'hala@gmail.com'),('Ali' , 'ali18@gmail.com'),('Ahmad' , 'ahmad@gmail.com'),('Omar' , 'omar@gmail.com');

INSERT INTO courses (title , code) VALUES ('DataBase', 'ENCS331'), ('Java', 'ENCS132'), ('OP', 'ENCS233');

INSERT INTO enrollments(student_id ,course_id , grade )VALUES (1, 1 , 90), (1, 2 , 85), 
(2, 1 , 80) , (2, 3 , 83) , (3, 2 , 94), (3, 3 , 93) , (4, 1, 87) , (4, 1 , 89), (5, 2 ,80), (5, 3 , 83) ;

SELECT * from student; 

SELECT * from courses; 

SELECT s.name  AS student_name, c.title AS course_title, e.grade, e.enrolled_at
FROM enrollments e
INNER JOIN student  s ON e.student_id = s.ID
INNER JOIN courses  c ON e.course_id  = c.ID;

SELECT s.name , e.course_id 
FROM student s 
LEFT JOIN enrollments e ON s.id = e.student_id
where e.course_id IS NULL;

SELECT c.title  AS course_title, AVG(e.grade) AS avg_grade
FROM enrollments e
INNER JOIN courses c ON c.ID = e.course_id
GROUP BY c.ID, c.title;

SELECT s.name , AVG(e.grade) AS avg_grade
From enrollments e 
INNER JOIN student s ON s.ID = e.student_id
GROUP BY s.ID , s.name
Having AVG(e.grade) > 75;


UPDATE enrollments
SET grade = 99
WHERE student_id = 1 AND course_id =1 ;

SELECT * FROM enrollments WHERE student_id = 1;

SELECT * FROM enrollments;

DELETE FROM enrollments
WHERE student_id = 4 AND course_id = 1;
SELECT * FROM enrollments WHERE student_id = 4;
SELECT * FROM student WHERE ID = 4;
SELECT * FROM courses WHERE ID = 1;

EXPLAIN SELECT * 
FROM enrollments 
WHERE student_id = 1;

CREATE INDEX idx_enrollments_student_id ON enrollments(student_id);

EXPLAIN SELECT * 
FROM enrollments 
WHERE student_id = 1;




