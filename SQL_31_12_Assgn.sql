SHOW DATABASES;
USE employees;
SHOW TABLES;
SELECT * FROM employee_data;

DELIMITER //

CREATE TRIGGER before_insert_employee
BEFORE INSERT ON employee_data
FOR EACH ROW
BEGIN
    IF NEW.salary < 10000 THEN
        SET NEW.salary = 10000;
    END IF;
END;
//

DELIMITER ;

INSERT INTO employee_data VALUES (18, 'Navin', 21, 'HR', 8000);


SELECT * FROM employee_data;

SHOW DATABASES;
USE EMPLOYEES;
SHOW TABLES;

DROP TRIGGER IF EXISTS before_delete_employee;

CREATE TABLE employees_details (
    emp_id INT,
    emp_name VARCHAR(50),
    salary INT
);

INSERT INTO employees_details VALUES (116, 'Kevin', 13000);

SELECT * FROM employees_details;

CREATE TABLE employee_backup (
    emp_id INT,
    emp_name VARCHAR(50),
    salary INT,
    deleted_date DATE
);

DELIMITER //

CREATE TRIGGER before_delete_employee
BEFORE DELETE ON employees_details
FOR EACH ROW
BEGIN
    INSERT INTO emp_backup
    (emp_id, emp_name, salary, deleted_date)
    VALUES
    (OLD.emp_id, OLD.emp_name, OLD.salary, CURDATE());
END;
//

DELIMITER ;

DELETE FROM employees_details WHERE emp_id = 116;
SELECT * FROM employees_details;




