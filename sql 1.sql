create database  company;
use company;

CREATE TABLE employee (
 emp_id INT PRIMARY KEY AUTO_INCREMENT,
 e_name VARCHAR(50),
 dept VARCHAR(50),
 salary DECIMAL(10,2),
 age INT,
 city VARCHAR(50),
 joining_date DATE
);

describe employee;

INSERT INTO employee (e_name, dept, salary, age, city, joining_date) VALUES
('Amit', 'IT', 60000, 28, 'Delhi', '2022-03-15'),
('Riya', 'HR', 45000, 25, 'Mumbai', '2021-06-10'),
('John', 'IT', 75000, 32, 'Bangalore', '2020-01-20'),
('Sara', 'Finance', 50000, 29, 'Delhi', '2023-02-12'),
('David', 'IT', 80000, 35, 'Mumbai', '2019-11-05'),
('Neha', 'HR', 47000, 27, 'Delhi', '2022-07-19'),
('Raj', 'Finance', 52000, 31, 'Bangalore', '2021-09-23'),
('Priya', 'IT', 62000, 26, 'Delhi', '2023-01-01');


drop table employee;
select * from employee;

## Exercises
## Basic SELECT & WHERE
## 1. Display all employee details
select * from employees;

## 2. Show only employee names and salaries
select  e_name,salary from employee;

## 3. Find employees with salary > 60000
select * from employee where salary>60000;

## 4. Find employees from Delhi
select * from employee where city="delhi";

## 5. Find employees aged between 25 and 30 
select * from employee where age between 25 and 30;

## ORDER BY
## 6. Sort employees by salary (ascending)
select * from employee order by salary asc;

## 7. Sort employees by age (descending)
select * from employee order by age desc;

## 8. Show employees sorted by department, then salary 
select * from employee order by dept asc,salary asc ;

## DISTINCT
## 9. List unique departments
select distinct dept from  employee; 

## 10. List unique cities 
select distinct city from employee;

## LIMIT
## 11. Show top 3 highest paid employees
select * from employee order by salary desc limit 3;

## 12. Show 2 youngest employees 
select * from employee order by age desc limit 2;

## Aggregate Functions
## 13. Find total number of employees
select count(*) from employee;

## 14. Find average salary
select avg(salary) from employee;

## 15. Find maximum salary
select max(salary) from employee;

## 16. Find minimum salary
select min(salary) from employee;

## 17. Find total salary of all employees 
select sum(salary) from employee;

## GROUP BY
## 18. Count employees in each department
select dept,count(*) from employee group by dept ;

## 19. Find average salary per department
select dept,avg(salary) from employee group by dept;

## 20. Find total salary per city 
select city,sum(salary) from employee group by city;

## HAVING
## 21. Show departments with more than 2 employees
select dept,count(*) from employee group by dept having count(*)>2; 

## 22. Show departments where average salary > 60000 
select dept,avg(salary) from employee group by dept having avg(salary)>60000;

## LIKE Operator
## 23. Find employees whose name starts with 'A'
select * from employee where e_name like "a%";

## 24. Find employees whose name ends with 'a'
select * from employee where e_name like "%a";

## 25. Find employees whose name contains 'i' 
select * from employee where e_name like "%i%";

## IN / NOT IN
## 26. Find employees from Delhi or Mumbai
select * from employee where city  in ("delhi" or "mumbai");

## 27. Find employees NOT in IT department 
select * from employee where dept not in ("it");

## BETWEEN
## 28. Find employees with salary between 50000 and 70000
select * from employee where salary between 50000 and 70000;

## 29. Find employees who joined between 2021 and 2023 
select * from employee where joining_date between "2021-06-10" and "2023-01-01";

## UPDATE
## 30. Increase salary of all IT employees by 10% 
set sql_safe_updates=0;
update  employee set salary=salary * 1.10 where dept="it";

select * from employee;

## DELETE
## 31. Delete employees with salary < 45000 
delete from employee where salary<45000;






