SELECT 
    d.dept_id,
    d.dept_name,
    COUNT(DISTINCT e.emp_id) AS total_employees,
    COUNT(DISTINCT p.project_id) AS total_projects,
    COALESCE(SUM(t.hours), 0) AS total_hours_worked,
    COALESCE(SUM(s.amount), 0) AS total_sales,
    ROUND(AVG(EXTRACT(YEAR FROM AGE(CURRENT_DATE, e.hire_date))), 2) AS avg_tenure_years
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id
LEFT JOIN projects p ON d.dept_id = p.dept_id
LEFT JOIN emp_projects ep ON e.emp_id = ep.emp_id AND p.project_id = ep.project_id
LEFT JOIN timesheets t ON e.emp_id = t.emp_id AND p.project_id = t.project_id
LEFT JOIN project_sales s ON p.project_id = s.project_id
GROUP BY d.dept_id, d.dept_name
ORDER BY total_sales DESC;
