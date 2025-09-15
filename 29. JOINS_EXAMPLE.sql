--Show all departments and employees, even if a department has no employees or an employee has no department.
SELECT 
    d.department_name, 
    e.name AS employee
FROM departments d
FULL OUTER JOIN employees e 
    ON d.department_id = e.department_id
ORDER BY d.department_name;

--Show all employees and the projects they work on (with their role).
SELECT 
    e.name AS employee, 
    p.project_name, 
    ep.role
FROM employees e
JOIN employee_projects ep 
    ON e.employee_id = ep.employee_id
JOIN projects p 
    ON ep.project_id = p.project_id
ORDER BY e.name;

--Show employees along with their manager’s name.
SELECT 
    e.name AS employee, 
    m.name AS manager
FROM employees e
LEFT JOIN employees m 
    ON e.manager_id = m.employee_id
ORDER BY manager, employee;

