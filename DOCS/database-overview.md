# Database Overview

## Project Database

The Employee Management System uses Oracle Database.

## Tables

### DEPARTMENTS
Stores company departments.

### EMPLOYEES
Stores employee information, including:
- Employee name
- Email
- Phone
- Birth date
- Hire date
- Salary
- Employment status

### POSITIONS
Stores available job positions.

### EMPLOYEE_POSITIONS
Stores employee position assignments and employment history.

### SALARY_HISTORY
Stores employee salary change records.

## Database Relationships

- DEPARTMENTS → EMPLOYEES: One-to-Many
- EMPLOYEES → EMPLOYEE_POSITIONS: One-to-Many
- POSITIONS → EMPLOYEE_POSITIONS: One-to-Many
- EMPLOYEES → SALARY_HISTORY: One-to-Many
