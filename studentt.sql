CREATE DATABASE studentdb;

USE studentdb;

CREATE TABLE student (
    id INT AUTO_INCREMENT PRIMARY KEY,
    NAME VARCHAR(100),
    email VARCHAR(100),
    course VARCHAR(100)
);

SELECT * FROM student;

UPDATE student
SET NAME = "Asad"
WHERE id =3; 