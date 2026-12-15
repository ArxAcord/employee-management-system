
-- ==========================================
-- EMPLOYEE MANAGEMENT SYSTEM
-- 02. INSERT SAMPLE DATA
-- ==========================================

-- 1. DEPARTMENTS

INSERT INTO departments (department_name)
VALUES ('IT');

INSERT INTO departments (department_name)
VALUES ('HR');

INSERT INTO departments (department_name)
VALUES ('Finance');


-- 2. POSITIONS

INSERT INTO positions (position_name)
VALUES ('Database Administrator');

INSERT INTO positions (position_name)
VALUES ('Junior Developer');

INSERT INTO positions (position_name)
VALUES ('Senior Developer');

INSERT INTO positions (position_name)
VALUES ('Team Lead');


-- 3. EMPLOYEES

INSERT INTO employees (
    department_id, employee_name, email, phone,
    birth_date, hire_date, salary
)
VALUES (
    2, 'Anna Wilson', 'anna@company.com', '069555555',
    DATE '1996-02-25', DATE '2023-03-20', 15000
);

INSERT INTO employees (
    department_id, employee_name, email, phone,
    birth_date, hire_date, salary
)
VALUES (
    3, 'Peter Davis', 'peter@company.com', '069666666',
    DATE '1992-01-10', DATE '2020-07-07', 25000
);

INSERT INTO employees (
    department_id, employee_name, email, phone,
    birth_date, hire_date, salary
)
VALUES (
    2, 'Maria Johnson', 'maria@company.com', '069444444',
    DATE '1994-06-18', DATE '2021-09-15', 45000
);

INSERT INTO employees (
    department_id, employee_name, email, phone,
    birth_date, hire_date, salary
)
VALUES (
    1, 'David Brown', 'david@company.com', '069333333',
    DATE '1998-11-03', DATE '2024-02-01', 9000
);

INSERT INTO employees (
    department_id, employee_name, email, phone,
    birth_date, hire_date, salary
)
VALUES (
    1, 'John Miller', 'john@company.com', '069222222',
    DATE '1992-08-20', DATE '2022-05-10', 13000
);

INSERT INTO employees (
    department_id, employee_name, email, phone,
    birth_date, hire_date, salary
)
VALUES (
    1, 'Alex Smith', 'alex@company.com', '069111111',
    DATE '1995-04-12', DATE '2023-01-15', 55000
);


-- 4. EMPLOYEE_POSITIONS

INSERT INTO employee_positions (
    employee_id, position_id, start_date, end_date
)
VALUES (
    1, 3, DATE '2024-03-01', DATE '2026-11-30'
);

INSERT INTO employee_positions (
    employee_id, position_id, start_date
)
VALUES (
    1, 2, DATE '2026-12-01'
);

INSERT INTO employee_positions (
    employee_id, position_id, start_date
)
VALUES (
    2, 1, DATE '2026-07-01'
);

INSERT INTO employee_positions (
    employee_id, position_id, start_date
)
VALUES (
    3, 3, DATE '2024-09-01'
);


COMMIT;
