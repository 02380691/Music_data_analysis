-- sql cheat-sheet ques
use data;
select * from student
order by id
limit 2 offset 5;  -- offset tells how many rows we have to left,and limit tell how many to give after offset

select * from childrens
intersect    -- it will retrun rows that are common to both select statement. 
select * from student;

