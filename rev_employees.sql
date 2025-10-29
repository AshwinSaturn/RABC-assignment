CREATE DATABASE IF NOT EXISTS revature;
USE revature;

DROP TABLE IF EXISTS rev_roles;
DROP TABLE IF EXISTS rev_employees;

CREATE TABLE rev_employees (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    full_name VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE rev_roles (
    role_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_id INT,
    role_name ENUM('manager', 'employee', 'servant'),
    FOREIGN KEY (emp_id) REFERENCES rev_employees(emp_id) ON DELETE CASCADE
);


INSERT INTO rev_employees (username, password, full_name, email) VALUES
('john', 'password123', 'John Mathew', 'john@example.com'),
('sophia', 'password123', 'Sophia D', 'sophia@example.com'),
('rahul', 'password123', 'Rahul S', 'rahul@example.com'),
('meera', 'password123', 'Meera P', 'meera@example.com'),
('vijay', 'password123', 'Vijay Kumar', 'vijay@example.com'),
('anita', 'password123', 'Anita L', 'anita@example.com');


INSERT INTO rev_roles (emp_id, role_name) VALUES
((SELECT emp_id FROM rev_employees WHERE username='john'), 'manager'),
((SELECT emp_id FROM rev_employees WHERE username='sophia'), 'employee'),
((SELECT emp_id FROM rev_employees WHERE username='rahul'), 'employee'),
((SELECT emp_id FROM rev_employees WHERE username='meera'), 'servant'),
((SELECT emp_id FROM rev_employees WHERE username='vijay'), 'servant'),
((SELECT emp_id FROM rev_employees WHERE username='anita'), 'employee');

