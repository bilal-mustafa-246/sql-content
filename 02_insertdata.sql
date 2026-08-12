INSERT INTO users (NAME, email, gender, date_of_birth, salary) VALUES
('Aarav', 'aarav@example.com', 'Male', '1995-05-14', 65000.00),
('Ananya', 'ananya@example.com', 'Female', '1990-11-23', 72000.00),
('Raj', 'raj@example.com', 'Male', '1988-02-17', 58000.00),
('Sneha', 'sneha@example.com', 'Female', '2000-08-09', 50000.00),
('Farhan', 'farhan@example.com', 'Male', '1993-12-30', 61000.00),
('Priyanka', 'priyanka@example.com', 'Female', '1985-07-12', 84000.00),
('Aisha', 'aisha@example.com', 'Female', '1997-03-25', 56000.00),
('Aditya', 'aditya@example.com', 'Male', '1992-06-17', 69000.00),
('Meera', 'meera@example.com', 'Female', '1989-09-05', 77000.00),
('Ishaan', 'ishaan@example.com', 'Male', '2001-10-02', 45000.00),
('Tanvi', 'tanvi@example.com', 'Female', '1994-04-18', 62000.00),
('Rohan', 'rohan@example.com', 'Male', '1986-12-01', 75000.00),
('Zoya', 'zoya@example.com', 'Female', '1998-01-15', 54000.00),
('Karan', 'karan@example.com', 'Male', '1990-08-22', 68000.00),
('Nikita', 'nikita@example.com', 'Female', '1987-03-10', 71000.00),
('Manav', 'manav@example.com', 'Male', '1996-11-29', 61000.00),
('Divya', 'divya@example.com', 'Female', '1991-02-28', 57000.00),
('Harshit', 'harshit@example.com', 'Male', '1993-09-09', 65000.00),
('Ritika', 'ritika@example.com', 'Female', '1999-05-05', 52000.00),
('Imran', 'imran@example.com', 'Male', '1995-07-30', 63000.00),
('Juhi', 'juhi@example.com', 'Female', '1992-10-14', 59000.00),
('Tushar', 'tushar@example.com', 'Male', '1990-01-08', 73000.00),
('Lata', 'lata@example.com', 'Female', '1984-11-11', 78000.00),
('Yash', 'yash@example.com', 'Male', '1997-06-06', 64000.00),
('Fatima', 'fatima@example.com', 'Female', '1993-03-03', 55000.00);


-- select name,email,salary from users where date_of_birth is not null;
-- select name,email,salary from users where date_of_birth between '1990-09-09' and '1999-09-09';

SELECT NAME,email,salary FROM users WHERE gender IN ('Male','Female');

SELECT * FROM users WHERE gender = 'Female' AND salary > 70000 ORDER BY date_of_birth DESC LIMIT 3;

SELECT * FROM users;

-- update users set salary = 50000 where id =1;
UPDATE users SET NAME = 'Ayesha Khan' WHERE email = 'aisha@example.com';

UPDATE users SET gender = 'Other' WHERE NAME = 'Ishaan';
DELETE FROM USER WHERE NAME = 'Ishaan';



-- SELECT
--     ROUND(SUM(data_length + index_length) / 1024 / 1024, 2) AS size_mb
-- FROM information_schema.tables
-- WHERE table_schema = 'startersql';

ALTER TABLE users ADD CONSTRAINT unique_email UNIQUE (email); -- add unique constraint to a column

ALTER TABLE users ADD CONSTRAINT chk_dob CHECK (date_of_birth > '2000-01-01'); -- add check constraint to a column

ALTER TABLE users MODIFY COLUMN NAME VARCHAR(100) NOT NULL; -- add not null constraint to a column

ALTER TABLE users ALTER COLUMN is_active SET DEFAULT TRUE; -- gives default value to a column

ALTER TABLE users ADD PRIMARY KEY (id); -- making column a primary key

SHOW CREATE TABLE users;

SELECT COUNT(*) FROM users;

SELECT MIN(salary) AS min_salary, MAX(salary) AS max_salary FROM users;

SELECT SUM(salary) AS total_payroll FROM users;

SELECT AVG(salary) AS avg_salary FROM users;

SELECT gender, AVG(salary) AS avg_salary
FROM users
GROUP BY gender;

SELECT NAME, LENGTH(NAME) AS name_length FROM users;

SELECT gender, SUM(LENGTH(NAME)) AS total_name_length
FROM users GROUP BY gender;

SELECT NAME, LOWER(NAME) AS lowercase_name, 
CONCAT(LOWER(NAME), '123') AS username, 
DAY(date_of_birth) AS DAY, 
MONTH(date_of_birth) AS MONTH, 
YEAR(date_of_birth) AS YEAR, 
YEAR(NOW()) AS CUR_YEAR FROM users;


SELECT NAME, UPPER(NAME) AS uppercase_name FROM users;

SELECT NOW() AS timee FROM users;

SELECT NAME, DATEDIFF(CURDATE(), date_of_birth) AS days_lived FROM users;

SELECT NAME, TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) AS age FROM users;

SELECT DATEDIFF('2026-08-10', '2026-08-01') AS days;

SELECT salary,
ROUND(salary) AS rounded,
FLOOR(salary) AS floored,
CEIL(salary) AS ceiled
FROM users;

SELECT ROUND(12.3466, 2) AS rounded;
-- 12.35

SELECT NAME, gender,
IF(gender = 'Female', 'Yes', 'No') AS is_female
FROM users;

SELECT CURDATE();

SELECT NOW() AS noww;
SELECT TIMESTAMP() AS ts;

SELECT CURRENT_DATE();
SELECT CURRENT_TIME();
SELECT CURRENT_TIMESTAMP();

SELECT MINUTE(CURRENT_TIMESTAMP) AS YEAR;














