create database school2;
use school2;

create table student(
st_id int  primary key,
st_name varchar(20)
);

describe student;
 
 insert into student(st_id,st_name) values
 (101, "Pankaj"),
 (102, "Niraj"),
 (103, "Ram" );

create table courses(
c_id int primary key,
c_name varchar(20)
);

 insert into courses(c_id, c_name) values
 (101, "Bsc"),
 (102 ,"Msc"),
 (103 ,"Bca"),
 (104, "Mca"),
 (105, "Dsa");

select * from courses;

## INNER JOIN

select *
from student
inner join courses
on student.st_id=courses.c_id;

## LEFT join

select *
from student as s
left join courses as c
on s.st_id=c.c_id;

## RIGHT join

select *
from student as s
right join courses as c
on s.st_id=c.c_id;

## FULL join 

select *
from student as s
left join courses as c
on s.st_id=c.c_id
union
select *
from student as s
right join courses as c
on s.st_id=c.c_id;


## SELF loin
select *
from student as s
join courses as c
on s.st_id=c.c_id;


select c_id from courses where c_id %2=0;

select c_name,c_id from courses where c_id in
 (select c_id from courses where c_id %2=0);













