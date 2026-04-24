CREATE DATABASE IF NOT EXISTS HACKATHON;
USE HACKATHON;

CREATE TABLE IF NOT EXISTS department(
	department_Id INT PRIMARY KEY,
    departmen_name VARCHAR(20) UNIQUE,
    location VARCHAR(255) 
);
CREATE TABLE IF NOT EXISTS employee(
    employeeid INT PRIMARY KEY,
    fullName VARCHAR(30),
    email VARCHAR(50) UNIQUE,
    phonenumber VARCHAR(15), -- DATE DEFAULT (CURRENT_DATE),
    hiredate DATE,
    departmentid VARCHAR(10) -- FLOAT CHECK (avgScore > 0),
    -- FOREIGN KEY (employeeId) REFERENCES empolyee(departmentId)
);
CREATE TABLE IF NOT EXISTS project(
	projectid INT,
    projectname VARCHAR(150),
    budget DECIMAL(15,2),
    status VARCHAR(50)
); 
CREATE TABLE assignment(
    assignmentid INT PRIMARY KEY,
    employeeid INT,
    `role` VARCHAR(50),
    bonusamount DECIMAL(10,2)
    -- PRIMARY KEY (assignment, employee_id),
    -- FOREIGN KEY (assignment_id) REFERENCES employee(empolyee_id)
    -- FOREIGN KEY (product_id) REFERENCES Product(product_id)
);
INSERT INTO department (department_Id, departemnt_Name) VALUES
('D001', 'information Technology', 'Floor4, BuidingA'),
('D002', 'Human Resources', 'Floor 2, Building B'),
('D003', 'Finance & Accounting', 'Floor 3, Building A'),
('D004', 'Marketing & Sales', 'Floor 5, Building C'),
('D005', 'Research & Development', 'Floor 6, Building D');
INSERT INTO assignment (assignment_Id, employee_id) VALUES
('E001', '1', 'Manager', '2000'),
('E003', '1', 'Developer', '1700'),
('E002', '4', 'Developer', '1500'),
('E004', '3', 'Tester', '1300'),
('E001', '5', 'Tester', '1000');
INSERT INTO employee (employee_id, full_name) VALUES
('E001', 'Nguyen Minh Anh', 'anh.nm@company.com', '0912345678', '2022-01-15','D001'),
('E002', 'Tran Thi Thanh', 'thanh.tt@company.com', '0923456789', '2021-05-20','D002'),
('E003', 'Pham Hoang Nam', 'nam.ph@company.com', '0934567890', '2023-03-10','D001'),
('E004', 'Le Thu Thao', 'thao.lt@company.com', '0945678901', '2020-11-25','D003'),
('E005', 'Vu Duc Cuong', 'cuong.vd@company.com', '0956789012', '2024-02-01','D005');
INSERT INTO project (employee_id, full_name) VALUES
('1', 'ERP System Upgrade', '500000', 'Active'),
('2', 'Mobile App Launch', '250000', 'Active'),
('3', 'Annual Financial Audit', '100000', 'Active'),
('4', 'Market Expansion Asia', '800000', 'Active'),
('5', 'AI Research Pilot', '150000', 'Active');
-- 1.3
UPDATE department
SET price = "Landmark Tower, HCM City"
WHERE department_Id = 3;
-- 1.4
UPDATE project
SET price = butget*0.2 
WHERE project_Id = 1;
-- 1.5
DELETE FROM assignment
WHERE bonus_amount < 1200 AND `role` = 'Active';
-- 2.6
select *
from project
where exists (
	select 1
	from project
	where project.budget > 300000 
    and project.budget = 'Active'
);
-- 2.7
select *
from employee
where full_name in (
select empolyee_id 
from empolyee
where full_name like '%Anh%'
);




