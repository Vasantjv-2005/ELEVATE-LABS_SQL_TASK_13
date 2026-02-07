-- ===============================
-- Task 13 : SQL Transactions
-- Database: intern_training_db
-- Table: employees_constraints
-- ===============================

USE intern_training_db;

-- Drop table if already exists (safe reset)
DROP TABLE IF EXISTS employees_constraints;

-- Create table with constraints
CREATE TABLE employees_constraints (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    age INT CHECK (age BETWEEN 18 AND 60),
    salary DECIMAL(10,2) CHECK (salary >= 30000),
    join_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'Active'
);

-- Insert sample data
INSERT INTO employees_constraints (full_name, email, age, salary)
VALUES
('Sunny', 'sunny@gmail.com', 22, 45000),
('Aman', 'aman@gmail.com', 25, 52000);

-- ===============================
-- TRANSACTION DEMO
-- ===============================

-- Start Transaction
START TRANSACTION;

-- Update salary
UPDATE employees_constraints
SET salary = salary + 5000
WHERE emp_id = 1;

-- Check temporary result
SELECT * FROM employees_constraints;

-- Rollback (cancel changes)
ROLLBACK;

-- Verify rollback worked
SELECT * FROM employees_constraints;

-- ===============================
-- COMMIT DEMO
-- ===============================

START TRANSACTION;

UPDATE employees_constraints
SET salary = salary + 3000
WHERE emp_id = 2;

-- Commit changes
COMMIT;

-- Final verification
SELECT * FROM employees_constraints;

-- ===============================
-- Isolation Level Check
-- ===============================

SHOW VARIABLES LIKE 'transaction_isolation';

-- ===============================
-- Example: Prevent Dirty Reads
-- ===============================

SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
