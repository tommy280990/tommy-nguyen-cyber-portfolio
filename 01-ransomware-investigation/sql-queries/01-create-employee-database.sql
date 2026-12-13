
-- Project: Cybersecurity Data Analysis & Ransomware Investigation
-- Section: Database Creation and Security
-- Training: Comtech Certificate IV Cyber Security

-- 1. Create database
CREATE DATABASE IF NOT EXISTS tommy_employees_db;

USE tommy_employees_db;

-- 2. Create employee table
CREATE TABLE IF NOT EXISTS employee_info (
    employee_ID INT(5) NOT NULL,
    name CHAR(10) NOT NULL,
    date_of_birth DATE NOT NULL,
    position CHAR(20) NOT NULL,
    email VARCHAR(50) NOT NULL,
    phone_no VARCHAR(45) NOT NULL,
    PRIMARY KEY (employee_ID)
);

-- 3. Insert employee records
INSERT INTO employee_info
(employee_ID, name, date_of_birth, position, email, phone_no)
VALUES
(1234, 'Mary', '1991-01-01', 'Engineer', 'Mary.1991@wpt.com', '981'),
(2345, 'Samuel', '1992-02-02', 'CEO', 'Samuel.1992@wpt.com', '982'),
(3456, 'John', '1983-03-03', 'Data Analyst', 'John.1983@wpt.com', '984'),
(4567, 'David', '1984-04-04', 'Engineer', 'David.1984@wpt.com', '984'),
(5678, 'Mark', '1985-05-05', 'Manager', 'Mark.1985@wpt.com', '985'),
(6789, 'Jack', '1986-06-06', 'Manager', 'Jack.1986@wpt.com', '986'),
(7890, 'Kyle', '1987-07-07', 'Salesman', 'Kyle.1987@wpt.com', '987'),
(8901, 'Michael', '1988-08-08', 'Salesman', 'Michael.1988@wpt.com', '988'),
(9012, 'Jared', '1978-01-01', 'Engineer', 'jared.1978@wpt.com', '989'),
(9013, 'Brandon', '1979-02-02', 'Network Admin', 'Brandon.1979@wpt.com', '990'),
(9014, 'Karen', '1984-03-03', 'Data Analyst', 'Karen.1984@wpt.com', '991');

-- 4. Insert James with MD5-hashed phone number
INSERT INTO employee_info
(employee_ID, name, date_of_birth, position, email, phone_no)
VALUES
(1257, 'James', '1994-11-18', 'Engineer',
 'James.1994@wpt.com', MD5('993'));

-- 5. Display all employee records
SELECT * FROM employee_info;
