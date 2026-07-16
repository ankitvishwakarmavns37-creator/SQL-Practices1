create database company2;
use company2;

create table employees(
e_id int(20) primary key auto_increment,
e_name varchar(20),
e_dept varchar(30),
e_salary float(10,2),
e_age int(100),
e_city varchar(30)
);

describe employees;

insert into employees (e_name,e_dept, e_salary, e_age, e_city) values
("karan", "IT", 60000, 28, "Delhi"),
("Neha", "HR", 45000, 32, "mumbai"),
("Amit", "IT", 80000, 35, "Delhi"),
("Abhi", "Finance", 70000, 29, "Pune"),
("karan", "HR",40000, 30, "Delhi");

set sql_safe_updates=0;
DELETE FROM employees;
select * from employees;

## WHERE Clause Questions
## 1. IT department ke employees dikhao
select * from  employees where e_dept="it";

## 2. Salary 50000 se zyada walon ka data nikalo
select * from employees where e_salary>50000;

##3. Delhi city ke employees dikhao
select * from employees where e_city="delhi";

## 4. Age 30 se kam employees list karo
select * from employees where e_age <30;

## 5. Salary 60000 aur 80000 ke beech wale employees dikhao
select * from employees where e_salary between 60000 and 80000;

## AND / OR Clause Questions
## 6. IT department AND salary > 70000 wale employees
select * from employees where e_dept ="it" and e_salary>70000; 

## 7. HR OR Finance department ke employees
select * from employees where e_dept="HR" or e_dept="Finance";

## 8. City Delhi AND age > 30
Select * from employees where e_city="delhi" and e_age>30;

## 9. Salary < 50000 OR age < 28
select * from employees where e_salary<50000 or e_age <28;

## 10. IT department AND city Delhi AND salary > 50000
select * from employees where e_dept="it" and e_city="delhi" and e_salary>50000;

## ORDER BY Clause Questions
## 11. Employees ko salary ke according ascending order me dikhao
select * from employees order by e_salary asc;

## 12. Employees ko salary ke according descending order me dikhao
select * from employees order by e_salary desc;

## 13. Employees ko age ke according sort karo
select * from employees order by e_age asc;

## 14. Department ke basis par sort karo, phir salary descending
select * from employees order by e_dept asc ,e_salary desc ;

## 15. Delhi city ke employees ko salary descending order me dikhao
select * from employees where e_city ="delhi" order by e_salary desc; 

## GROUP BY Clause Questions
## 16. Har department ka total number of employees nikalo
select e_dept,count(*) from employees group by e_dept;

## 17. Har department ka average salary nikalo
select e_dept,avg(e_salary) from employees group by e_dept;

## 18. City-wise employee count nikalo
select e_city,count(*) from employees group by e_city;

##19. Department-wise maximum salary find karo
select e_dept,max(e_salary) from employees group by e_dept;

## 20. City-wise minimum salary nikalo
select e_city ,min(e_salary) from employees group by e_city;

## HAVING Clause Questions
use company2;
## 21. Sirf un departments ko dikhao jinka average salary > 60000
select e_dept,avg(e_salary)  from employees group by e_dept having avg(e_salary)>60000; 

## 22. Sirf un cities ko dikhao jahan employees > 1
select e_city,count(*) from employees group by e_city having count(*)>1;

## 23. Departments jahan maximum salary > 70000
select e_dept, max(e_salary) from employees group by e_dept having max(e_salary)>70000;
 
## 24. City-wise group banao aur sirf wahi dikhao jahan average age > 30
select e_city,avg(e_age) from employees group by e_city having avg(e_age)>30;

## 25. Department-wise total salary dikhao jahan total salary > 100000
select e_dept,sum(e_salary) from employees group by e_dept having sum(e_salary)>100000;

select * from employees;

## LIMIT Clause Questions
## 26. Top 3 highest paid employees dikhao
select * from employees order by e_salary desc limit 3;

## 27. First 2 records dikhao
select * from employees limit 2;

## 28. Salary descending order me sirf top 1 employee
select * from employees order by e_salary desc limit 1;

## 29. HR department ke first 2 employees
select * from employees where e_dept="hr"  limit 2;

## 30. Lowest salary wale 3 employees
select * from employees order by e_salary asc limit 3;

## OFFSET Clause Questions
## 31. Salary descending order me 2nd highest salary wala employee
select * from employees order by e_salary desc limit 1 offset 1;

## 32. First 2 records skip karke next 2 records dikhao
select * from employees limit 2 offset 2; 

## 33. Top 5 salaries me se 3rd aur 4th employee
select * from employees  order by e_salary desc limit 2 offset 2 ;

## 34. IT department ke first record skip karke next record dikhao
select * from employees order by e_dept limit 1 offset 1;

## 35. Age ascending order me first 1 skip karke next 3 dikhao
select * from employees order by e_age asc limit 3 offset 1;

select *from employees;

## Mixed Clauses (Real Interview Type)
## 36. Department-wise average salary nikalo aur sirf wahi dikhao jahan avg salary > 50000, order by avg salary desc
select e_dept,avg(e_salary) from employees group by e_dept having avg(e_salary)> 50000 order by  avg(e_salary)desc;

## 37. Delhi city ke employees ka department-wise count dikhao
select e_dept,e_city,count(*) from employees where e_city="delhi"  group by e_dept; 

## 38. HR ya IT department ke employees ko salary descending order me dikhao, sirf top 2
select * from employees where e_dept ="hr" or e_dept = "it" order by e_salary desc limit 2;

## 39. City-wise employee count dikhao jahan count > 1
select e_city,count(*) from employees group by e_city  having count(*) >1;

## 40. Highest paid employee from each department find karo
select e_dept,max(e_salary) from employees group by e_dept  ;

select * from employees;















