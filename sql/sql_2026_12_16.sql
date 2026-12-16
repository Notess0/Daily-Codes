CREATE TABLE departments (
  department_id INT PRIMARY KEY AUTO_INCREMENT,
  department_name VARCHAR(100) NOT NULL,
  location VARCHAR(100)
);

CREATE TABLE employees (
  employee_id INT PRIMARY KEY AUTO_INCREMENT,
  employee_name VARCHAR(100) NOT NULL,
  department_id INT NOT NULL,
  salary DECIMAL(10, 2),
  hire_date DATE,
  FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE projects (
  project_id INT PRIMARY KEY AUTO_INCREMENT,
  project_name VARCHAR(150) NOT NULL,
  department_id INT NOT NULL,
  budget DECIMAL(12, 2),
  start_date DATE,
  end_date DATE,
  FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

INSERT INTO departments VALUES (1, 'Engineering', 'New York'), (2, 'Sales', 'Los Angeles'), (3, 'HR', 'Chicago');

INSERT INTO employees VALUES (1, 'John Smith', 1, 85000, '2020-03-15'), (2, 'Sarah Johnson', 1, 92000, '2019-07-22'), (3, 'Mike Brown', 2, 65000, '2021-01-10'), (4, 'Emily Davis', 3, 55000, '2020-11-05');

INSERT INTO projects VALUES (1, 'Mobile App', 1, 500000, '2023-01-01', '2024-06-30'), (2, 'Website Redesign', 1, 300000, '2023-06-01', '2024-03-31'), (3, 'Sales Campaign', 2, 150000, '2024-01-15', '2024-12-31');

SELECT e.employee_name, e.salary, d.department_name FROM employees e JOIN departments d ON e.department_id = d.department_id WHERE e.salary > 70000 ORDER BY e.salary DESC;

SELECT d.department_name, COUNT(e.employee_id) as employee_count, AVG(e.salary) as avg_salary FROM departments d LEFT JOIN employees e ON d.department_id = e.department_id GROUP BY d.department_id, d.department_name;

SELECT p.project_name, d.department_name, p.budget, COUNT(e.employee_id) as assigned_employees FROM projects p JOIN departments d ON p.department_id = d.department_id LEFT JOIN employees e ON e.department_id = p.department_id GROUP BY p.project_id, p.project_name, d.department_name, p.budget;

SELECT department_name, (SELECT COUNT(*) FROM employees WHERE department_id = departments.department_id) as total_employees FROM departments;

UPDATE employees SET salary = salary * 1.10 WHERE department_id = 1;

DELETE FROM projects WHERE end_date < CURDATE() AND budget < 200000;
