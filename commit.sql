SET autocommit =1;

COMMIT;

SELECT * FROM users;

DELETE FROM users WHERE id =6;

ROLLBACK;

UPDATE users SET salary = 72000 WHERE id = 2;



