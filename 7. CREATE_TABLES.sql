-- Employees table
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    dept_id INT NOT NULL,
    manager_id INT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE
);

-- Departments
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL
);

-- Projects
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    dept_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE
);

-- Employee assignments to projects
CREATE TABLE emp_projects (
    emp_id INT NOT NULL,
    project_id INT NOT NULL,
    role VARCHAR(50) NOT NULL,
    allocation_percent NUMERIC(5,2) NOT NULL CHECK (allocation_percent BETWEEN 0 AND 100),
    PRIMARY KEY (emp_id, project_id)
);

-- Timesheets (hours logged)
CREATE TABLE timesheets (
    ts_id SERIAL PRIMARY KEY,
    emp_id INT NOT NULL,
    project_id INT NOT NULL,
    work_date DATE NOT NULL,
    hours NUMERIC(5,2) NOT NULL
);

-- Sales table (linked to projects)
CREATE TABLE project_sales (
    sale_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    amount NUMERIC(12,2) NOT NULL,
    sale_date DATE NOT NULL
);
