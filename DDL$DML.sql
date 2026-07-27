create database school;
use school;

create table student(
st_id int(20)  Primary Key auto_increment,
 st_name  varchar(30),
 st_age int(100),
 email varchar(50) unique 
);

INSERT INTO student (st_name, st_age, email)
VALUES
('Ankit', 23, 'ankit@gmail.com'),
('Rahul', 22, 'rahul@gmail.com'),
('Priya', 21, 'priya@gmail.com'),
('Aman', 24, 'aman@gmail.com'),
('Neha', 20, 'neha@gmail.com'),
('Rohit', 25, 'rohit@gmail.com'),
('Sneha', 22, 'sneha@gmail.com'),
('Vikas', 23, 'vikas@gmail.com'),
('Pooja', 21, 'pooja@gmail.com'),
('Karan', 24, 'karan@gmail.com');

select * from student;

create table course(
c_id int (50) primary key auto_increment,
c_name varchar(30),
c_duration int(20)
);
 
 describe course;

INSERT INTO course (c_name, c_duration)
VALUES
('Python', 3),
('SQL', 2),
('Power BI', 2),
('Excel', 1),
('Data Analytics', 6),
('Machine Learning', 5),
('Java', 4),
('Web Development', 6),
('Cloud Computing', 4),
('Artificial Intelligence', 6);

select * from course;


##  DDL
## 1. Add a column phone_number to the Student table. 
alter table student add column phone_num varchar(12);

describe student;

## 2. Change the datatype of age from INT to SMALLINT.
alter table student modify st_age smallint;

## 3. Rename the table Student to Students. 
alter table student rename  to students; 
show tables;

## 4. Drop the column duration from the Course table. 
 alter table course drop column c_duration;
 desc course;
 select * from course;
 
 ## 5. Add a CHECK constraint to ensure age >= 18. 
 alter table students add constraint chk_age check (st_age>18);
select * from students;



#### DML 

## 1. Insert 5 records into the Students table. 
INSERT INTO students (st_name, st_age, email, phone_num)
VALUES
('Ravi', 20, 'ravi@gmail.com', '9876543201'),
('Priyanka', 21, 'priyanka@gmail.com', '9876543202'),
('Kamal', 22, 'kamal@gmail.com', '9876543203'),
('Ram', 19, 'ram@gmail.com', '9876543204'),
('Arun', 23, 'arun@gmail.com', '9876543205'); 
select* from students;

## 2. Insert multiple records into Course using a single query.
INSERT INTO course (c_name)
VALUES
('Python'),
('SQL'),
('Power BI'),
('Excel'),
('Machine Learning');
select * from course;
desc course;

## 3. Display all records from Students. 
select * from students;

## 4. Display only name and email from Students.
select st_name, email from students;

## 5. Update the email of a student whose student_id = 3.
update  students set email= "newemail.com " where st_id=3;

## 6. Increase age of all students by 1 year.
set sql_safe_updates =0;
update students set st_age=st_age+1;

## 7. Delete a student record where student_id = 5. 
delete  from students where st_id=5; 
select * from students;

## 8. Display students whose age is greater than 20. 
select * from students where st_age>20;

## 9. Display students sorted by age in descending order. 
select * from students  order by  st_age desc;

## 10. Display only the first 3 records from Students.
select * from students limit 3 ;
select * from students;






















