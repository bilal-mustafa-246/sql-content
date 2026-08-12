CREATE TABLE admin_users (
id INT PRIMARY KEY,
 NAME VARCHAR(100),
 email VARCHAR(100),
 gender ENUM('Male', 'Female', 'Other'),
 date_of_birth DATE,
 salary INT
);

INSERT INTO admin_users (id, NAME, email, gender, date_of_birth, salary) VALUES
(101, 'Anil Kumar', 'anil@example.com', 'Male', '1985-04-12', 60000),
(102, 'Pooja Sharma', 'pooja@example.com', 'Female', '1992-09-20', 58000),
(103, 'Rakesh Yadav', 'rakesh@example.com', 'Male', '1989-11-05', 54000),
(104, 'Fatima Begum', 'fatima@example.com', 'Female', '1990-06-30', 62000);

SELECT * FROM admin_users;


SELECT NAME,gender,salary, date_of_birth, 'User' AS ROLE FROM users
UNION
SELECT NAME, gender, salary, date_of_birth, 'Admin' AS ROLE FROM admin_users
ORDER BY date_of_birth DESC;

SELECT gender, COUNT(*) 
FROM users
GROUP BY gender;

SELECT gender, COUNT(*) AS total_users
FROM users
GROUP BY gender
ORDER BY total_users ASC;

ALTER TABLE users
ADD COLUMN referred_by_id INT;

UPDATE users SET referred_by_id = 1 WHERE id IN (2, 3, 13, 14,15,16,18,20);
UPDATE users SET referred_by_id = 2 WHERE id = 4; 

SELECT * FROM users;

SELECT
a.id,
a.name AS user_name,
b.name AS referred_by
FROM users a
INNER JOIN users b ON a.referred_by_id = b.id;





