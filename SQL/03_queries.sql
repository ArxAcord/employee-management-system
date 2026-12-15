
-- ==========================================
-- EMPLOYEE MANAGEMENT SYSTEM
-- 03. SQL QUERIES
-- ==========================================

-- 1. All employees with departments and current positions

SELECT
    e.employee_id,
    e.employee_name,
    d.department_name,
    p.position_name,
    e.salary
FROM employees e
LEFT JOIN departments d
    ON d.department_id = e.department_id
LEFT JOIN employee_positions ep
    ON ep.employee_id = e.employee_id
    AND ep.end_date IS NULL
LEFT JOIN positions p
    ON p.position_id = ep.position_id
ORDER BY e.employee_id;


-- 2. Employees ordered by salary

SELECT
    employee_name,
    salary
FROM employees
ORDER BY salary DESC;


-- 3. Employee count and total salary by department

SELECT
    d.department_name,
    COUNT(e.employee_id) AS employee_count,
    SUM(e.salary) AS total_salary
FROM departments d
LEFT JOIN employees e
    ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
ORDER BY total_salary DESC;


-- 4. Departments with more than one employee

SELECT
    d.department_name,
    COUNT(e.employee_id) AS employee_count
FROM departments d
JOIN employees e
    ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
HAVING COUNT(e.employee_id) > 1;


-- 5. Average salary by department

SELECT
    d.department_name,
    ROUND(AVG(e.salary), 2) AS avg_salary
FROM departments d
JOIN employees e
    ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
ORDER BY avg_salary DESC;


-- 6. Employees earning above company average

SELECT
    employee_name,
    salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
)
ORDER BY salary DESC;


-- 7. Employee salary categories

SELECT
    employee_name,
    salary,
    CASE
        WHEN salary >= 40000 THEN 'High'
        WHEN salary >= 20000 THEN 'Medium'
        ELSE 'Low'
    END AS salary_category
FROM employees
ORDER BY salary DESC;
