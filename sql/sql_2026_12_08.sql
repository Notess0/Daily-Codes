CREATE TABLE departments (
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10, 2),
    dept_id INT,
    hire_date DATE,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    proj_id INT PRIMARY KEY AUTO_INCREMENT,
    proj_name VARCHAR(100) NOT NULL,
    budget DECIMAL(12, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE emp_projects (
    emp_id INT,
    proj_id INT,
    hours_worked DECIMAL(5, 2),
    PRIMARY KEY (emp_id, proj_id),
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id),
    FOREIGN KEY (proj_id) REFERENCES projects(proj_id)
);

INSERT INTO departments VALUES (1, 'Sales', 'New York'), (2, 'Engineering', 'San Francisco'), (3, 'HR', 'Boston');
INSERT INTO employees VALUES (1, 'John Smith', 75000, 1, '2020-01-15'), (2, 'Jane Doe', 95000, 2, '2019-06-20'), (3, 'Bob Johnson', 65000, 1, '2021-03-10');
INSERT INTO projects VALUES (1, 'Website Redesign', 50000, '2023-01-01', '2023-06-30'), (2, 'Mobile App', 120000, '2023-02-01', '2024-01-31');
INSERT INTO emp_projects VALUES (1, 1, 160), (2, 1, 200), (2, 2, 240), (3, 1, 120);

SELECT e.emp_name, d.dept_name, e.salary FROM employees e JOIN departments d ON e.dept_id = d.dept_id;
SELECT p.proj_name, COUNT(e.emp_id) as employee_count, AVG(ep.hours_worked) as avg_hours FROM projects p LEFT JOIN emp_projects ep ON p.proj_id = ep.proj_id LEFT JOIN employees e ON ep.emp_id = e.emp_id GROUP BY p.proj_id;
SELECT e.emp_name, SUM(ep.hours_worked) as total_hours FROM employees e JOIN emp_projects ep ON e.emp_id = ep.emp_id GROUP BY e.emp_id ORDER BY total_hours DESC;
SELECT d.dept_name, AVG(e.salary) as avg_salary FROM departments d LEFT JOIN employees e ON d.dept_id = e.dept_id GROUP BY d.dept_id;
