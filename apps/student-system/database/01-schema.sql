USE sis_db;
CREATE TABLE students (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(100) NOT NULL, course VARCHAR(100) NOT NULL, status ENUM('Active','Inactive') NOT NULL DEFAULT 'Active');
INSERT INTO students(name,course,status) VALUES ('Student A','Cloud Computing','Active'),('Student B','DevOps','Active'),('Student C','Cloud Computing','Inactive');
