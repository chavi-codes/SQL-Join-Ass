CREATE DATABASE IF NOT EXISTS join_practice;
USE join_practice;
CREATE TABLE departments (
department_id INT PRIMARY KEY,
department_name VARCHAR(50),
location VARCHAR(50)
);
CREATE TABLE employees (
employee_id INT PRIMARY KEY,
employee_name VARCHAR(50),
department_id INT,
salary DECIMAL(10,2),
manager_id INT,
FOREIGN KEY (department_id)
REFERENCES departments(department_id),
FOREIGN KEY (manager_id)
REFERENCES employees(employee_id)
);
INSERT INTO departments (department_id, department_name, location) VALUES
(10, 'IT', 'Noida'),
(20, 'HR', 'Delhi'),
(30, 'Sales', 'Noida'),
(40, 'Finance', 'Delhi'),
(50, 'Marketing', 'Gurugram');

INSERT INTO employees (employee_id, employee_name, department_id, salary, manager_id) VALUES
(101, 'Amit', 10, 65000, NULL),
(102, 'Neha', 10, 50000, 101),
(103, 'Ravi', 20, 45000, NULL),
(104, 'Priya', 20, 55000, 103),
(105, 'Karan', 30, 40000, NULL),
(106, 'Simran', NULL, 35000, 101),
(107, 'Anjali', 10, 65000, 101),
(108, 'Vikram', NULL, 42000, NULL);

select * from departments;
select * from employees;

-- question for interviews;

-- 01. HR wants employees who belong to a department. Display their names and department names.
select e.employee_name , d.department_name
from employees e 
inner join departments d
on e.department_id = d.department_id
where e.department_id is not null;

-- 02. HR wants every employee, including those without a department.
select e.employee_name, d.department_id
from employees e
left join departments d
on d.department_id = e.department_id;

-- 03. Management wants every department, including empty departments, with employee names.
select d.department_name, e.employee_name
from departments d
right join employees e
on d.department_id = e.department_id;
-- 04. Find employees who have not been assigned any department.
select employee_name 
from employees
where department_id is null;
-- 05. Find departments that have no employees.
select d.department_name 
from departments d
left join employees e
on d.department_id = e.department_id
where e.employee_id is null;
-- 06. Find employees working in Noida-based departments.
select d.location, e.*
from employees e
left join departments d 
on d.department_id = e.department_id
where d.location = 'noida';
-- 07. Find IT employees earning more than 55,000.
select e.employee_name , e.salary
from employees e
left join departments d
on e.department_id = d.department_id
where e.salary >55000 and
 d.department_name = 'it';
-- 08. Show employee names, department names and salaries, highest salary first.
select e.employee_name , d.department_name , e.salary 
from employees e 
join departments d 
on e.department_id = d.department_id 
order by e.salary desc;
-- 09. Display every possible employee-department pairing for a planning exercise.
select e.employee_name ,d.department_name
from employees e
cross join departments d;

-- 10. Show all employees and departments, including unmatched records on both sides.
select e.employee_name , d.department_name
from employees e
left join departments d
on e.department_id = d.department_id

union

select d.department_name ,e.employee_name
from departments d
right join employees e 
on e.department_id = d.department_id;

-- 11. Count employees in each department, including empty departments.
select d.department_name , count(e.employee_id) as total_employee
from departments d
join employees e
on e.department_id = d.department_id
group by d.department_id,e.department_id;

-- 12. Calculate each department’s total salary expense, showing zero for empty departments.
select d.department_name, coalesce(sum(e.salary),0) as total_salary
from departments d
left join employees e
on d.department_id = e.department_id
group by d.department_id, d.department_name;

-- 13. Find departments with at least two employe12. Calculate each department’s total salary expense, showing zero for empty departments.
select d.department_name , count(e.employee_id) as total_employee
from departments d
join employees e
on e.department_id = d.department_id
group by d.department_id,e.department_id
having count(e.employee_id)>= 2;
-- 14. Find the average salary for each department with employees.
select d.department_name , avg(e.salary) as avg_salary
from departments d
right join employees e 
on d.department_id = e.department_id
group by d.department_id, d.department_name;
-- 15. Find the highest-paid employee(s) in each department, including ties.
select e.employee_name, d.department_name ,e.salary
from employees e
join departments d
on d.department_id = e.department_id
where e.salary= (
    select max(e.salary)
    from employees e2
    where e2.department_id = e.department_id);
-- 16. Find employees earning more than their department average.
select e.employee_name, d.department_name, e.salary
from employees e
inner join departments d
on e.department_id = d.department_id 
where e.salary > (
        select avg(e2.salary)
        from employees e2
        where e2.department_id = e.department_id);
-- 17. Display every employee with their manager name, including employees without a manager.
select e.employee_name as employee,
m.employee_name as manager
from employees e
left join employees m
on e.manager_id = m.employee_id;
-- 18. Find pairs of employees working in the same department without duplicate or reversed pairs.
select e.employee_name as first_employee,
s.employee_name as second_employee
from employee e
inner join employees s
on e.department_id = s.department_id
where e.employee_id >s.employee_id;


-- 19. Show all departments and only employees earning over 50,000, retaining departments with no qualifying
-- employee.
select d.department_name , e.employee_name , e.salary 

from departments d
left join employees e 

on d.department_id = e.department_id 
and e.salary > 50000;
-- 20. Find managers with at least two direct reports.
select m.employee_name as manager,
  count(e.employee_id ) as total_report
  from employees m
  join employees e 
  on m.employee_id = e.manager_id
  group by m.employee_id, m.employee_name
  having count(e.employee_id)>=2;
  