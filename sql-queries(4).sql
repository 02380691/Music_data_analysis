-- set operations
select id,name from student -- it will combine the result set of two or more select statement but without repeating values.
union
select id,name from childrens;

select id,name from student -- it will return the common rows
intersect
select id,name from childrens;
 
select id,name from student -- it will return the distinct rows from left table that are not in right table.
except
select id,name from childrens; 

-- transaction control commands

-- commit command is used to save all changes made during the current transaction and make them permanent.
-- rollback command is used to undo all the changes made during the current transaction and discard them.
