-- Departments table
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL
);

-- Employees table
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department_id INT REFERENCES departments(department_id),
    manager_id INT REFERENCES employees(employee_id)
);

-- Projects table
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    department_id INT REFERENCES departments(department_id)
);

-- Employee-Project mapping table (many-to-many)
CREATE TABLE employee_projects (
    employee_id INT REFERENCES employees(employee_id),
    project_id INT REFERENCES projects(project_id),
    role VARCHAR(50),
    PRIMARY KEY (employee_id, project_id)
);


-- Departments
INSERT INTO departments (department_name) VALUES
('HR'),
('IT'),
('Finance'),
('Marketing');

-- Employees
INSERT INTO employees (name, department_id, manager_id) VALUES
('Alice', 1, NULL),       -- HR Head
('Bob', 2, NULL),         -- IT Head
('Charlie', 3, NULL),     -- Finance Head
('David', 2, 2),          -- IT staff, reports to Bob
('Eva', 2, 2),            -- IT staff, reports to Bob
('Frank', 3, 3),          -- Finance staff, reports to Charlie
('Grace', 4, NULL);       -- Marketing Head

-- Projects
INSERT INTO projects (project_name, department_id) VALUES
('Website Upgrade', 2),
('Payroll System', 3),
('Recruitment Drive', 1),
('Ad Campaign', 4);

-- Employee Projects
INSERT INTO employee_projects (employee_id, project_id, role) VALUES
(2, 1, 'Lead'),     -- Bob leads Website Upgrade
(4, 1, 'Developer'),
(5, 1, 'Tester'),
(3, 2, 'Sponsor'),
(6, 2, 'Analyst'),
(1, 3, 'Coordinator'),
(7, 4, 'Manager');
