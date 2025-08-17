use data;
select * from student
where name in(select name from childrens);

select * from childrens
where id > any(select id from student);

select * from childrens
where id > all(select id from student);

select concat(id,' ',name) as full_name from student;
select substr(name from 1 for 3) as substr from student;
select length(name) as length from student;
select lower(name) as uppername from childrens;
select trim(both from name) as trimmed_name from student; -- we can use leading and trailing and both.
select left(name,5) as left_name from student;  -- rigth is also there. 
select replace(name,'Singh','Sharma') as replaced_name from student; -- but this is not a permanent change