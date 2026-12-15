
-- ==========================================
-- EMPLOYEE MANAGEMENT SYSTEM
-- 01. TABLE CREATION
-- ==========================================

-- 1. DEPARTMENTS
CREATE TABLE departments (
    department_id NUMBER GENERATED ALWAYS AS IDENTITY,
    department_name VARCHAR2(100) NOT NULL,

    CONSTRAINT pk_departments PRIMARY KEY (department_id),
    CONSTRAINT uq_department_name UNIQUE (department_name)
);

-- 2. POSITIONS
CREATE TABLE positions (
    position_id NUMBER GENERATED ALWAYS AS IDENTITY,
    position_name VARCHAR2(100) NOT NULL,

    CONSTRAINT pk_positions PRIMARY KEY (position_id),
    CONSTRAINT uq_position_name UNIQUE (position_name)
);

-- 3. EMPLOYEES
CREATE TABLE employees (
    employee_id NUMBER GENERATED ALWAYS AS IDENTITY,
    department_id NUMBER,
    employee_name VARCHAR2(100) NOT NULL,
    email VARCHAR2(150),
    phone VARCHAR2(20),
    birth_date DATE,
    hire_date DATE NOT NULL,
    is_active NUMBER(1,0) DEFAULT 1 NOT NULL,
    termination_date DATE,
    salary NUMBER,

    CONSTRAINT pk_employees PRIMARY KEY (employee_id),
    CONSTRAINT uq_employee_email UNIQUE (email),
    CONSTRAINT fk_employee_department
        FOREIGN KEY (department_id)
        REFERENCES departments(department_id),
    CONSTRAINT chk_employee_active
        CHECK (is_active IN (0, 1)),
    CONSTRAINT chk_employee_salary
        CHECK (salary IS NULL OR salary >= 0)
);

-- 4. EMPLOYEE_POSITIONS
CREATE TABLE employee_positions (
    employee_position_id NUMBER GENERATED ALWAYS AS IDENTITY,
    employee_id NUMBER NOT NULL,
    position_id NUMBER NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,

    CONSTRAINT pk_employee_positions
        PRIMARY KEY (employee_position_id),
    CONSTRAINT fk_ep_employee
        FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id),
    CONSTRAINT fk_ep_position
        FOREIGN KEY (position_id)
        REFERENCES positions(position_id),
    CONSTRAINT chk_ep_dates
        CHECK (end_date IS NULL OR end_date > start_date)
);

-- 5. SALARY_HISTORY
CREATE TABLE salary_history (
    history_id NUMBER GENERATED ALWAYS AS IDENTITY,
    employee_id NUMBER NOT NULL,
    old_salary NUMBER,
    new_salary NUMBER NOT NULL,
    change_date DATE DEFAULT SYSDATE,

    CONSTRAINT pk_salary_history PRIMARY KEY (history_id),
    CONSTRAINT fk_salary_history_employee
        FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id),
    CONSTRAINT chk_salary_history
        CHECK (
            (old_salary IS NULL OR old_salary >= 0)
            AND new_salary >= 0
        )
);   

