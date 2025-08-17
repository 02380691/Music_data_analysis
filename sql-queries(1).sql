create database data;
use data;

create table student(id int primary key, name varchar(30));

insert into student
values(1,'Rahul'),(2,'Rohan'),(3,'Rohit');

select * from student;

update student 
set id=4,name='John' 
where id=3;

ALTER TABLE student ADD age INT;
INSERT INTO student (id, name, age) VALUES
(1, 'Aarav Sharma', 20),
(2, 'Isha Verma', 19),
(3, 'Rohan Singh', 21),
(4, 'Meera Joshi', 20),
(5, 'Kabir Patel', 22),
(6, 'Simran Kaur', 19),
(7, 'Arjun Mehta', 21),
(8, 'Naina Rao', 20);

delete from student
where id=2;

grant select, insert on 
data.student to 'Rahul';

select * from student
order by id desc;

select id,count(age) from student
group by id;
select count(*) from student;

truncate table childrens;
drop table student;

create table childrens(id int primary key,name varchar(30),age int);
INSERT INTO childrens (id, name, age) VALUES
(1, 'Aarav Sharma', 20),
(2, 'Isha Verma', 19),
(3, 'Rohan Singh', 21),
(4, 'Meera Joshi', 20),
(9, 'Devansh Jain', 23),
(10, 'Ananya Das', 18),
(11, 'Yash Kapoor', 22),
(12, 'Tanya Batra', 19);

select * from student
join childrens on 
student.id=childrens.id;

select * from student 
left join childrens on
student.id=childrens.id
union
select * from student 
right join childrens on
student.id=childrens.id;

select * from student
cross join childrens;

select * from student s1,  -- this is a self join
student s2
where s1.id=s2.id;

select * from student -- matches columns with same name and same data
natural join childrens;