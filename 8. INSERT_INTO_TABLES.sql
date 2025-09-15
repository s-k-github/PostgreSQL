INSERT INTO departments (dept_name) VALUES
('HR'),
('IT'),
('Finance'),
('Sales');
INSERT INTO employees (emp_name, dept_id, manager_id, hire_date) VALUES
('Amit Sharma', 2, NULL, '2018-04-10'), 
('Sejal Mehta', 2, 1, '2019-06-15'),  
('Kiran Patil', 4, NULL, '2017-02-05'), 
('Ravi Nair', 4, 3, '2020-08-20'),     
('Priya Kulkarni', 3, NULL, '2016-03-25'); 
INSERT INTO projects (project_name, dept_id, start_date, end_date) VALUES
('ERP Implementation', 2, '2021-01-01', NULL),
('CRM Upgrade', 4, '2022-05-01', NULL),
('Payroll Automation', 3, '2020-07-01', '2021-12-31');
INSERT INTO emp_projects (emp_id, project_id, role, allocation_percent) VALUES
(1, 1, 'Manager', 50.00),
(2, 1, 'Developer', 100.00),
(3, 2, 'Manager', 50.00),
(4, 2, 'Executive', 100.00),
(5, 3, 'Manager', 100.00);
INSERT INTO timesheets (emp_id, project_id, work_date, hours) VALUES
(1, 1, '2023-08-01', 6.5),
(2, 1, '2023-08-01', 8.0),
(2, 1, '2023-08-02', 7.5),
(3, 2, '2023-08-01', 5.0),
(4, 2, '2023-08-01', 7.0),
(5, 3, '2021-09-15', 6.0);
INSERT INTO project_sales (project_id, amount, sale_date) VALUES
(2, 500000.00, '2023-10-01'),
(2, 300000.00, '2023-11-01'),
(1, 200000.00, '2023-12-15');
