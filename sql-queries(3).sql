-- date and time commands
use data;
select current_date();
select current_time();
select current_timestamp();
select date_add('2024-04-11',interval 4 day) as new_date; -- it will increase date by 4 days.
select date_sub('2024-04-11',interval 4 day) as new_date;
select extract(day from '2024-07-11') as extracted_part;
select timestampdiff(day,'2023-04-23','2024-04-23') as difference;
select datediff('2024-04-23','2023-04-23') as days_difference;

-- conditional expressions

select id,name,
case
when id<3 then 'Low Value'
when id<10 then 'Mid Value'
else 'High Value'
end as case_statement from childrens;

select id,name,age,
if(age>20,'Senior','Junior') as if_statement from student;

select coalesce(name) as coalesce from student;-- it returns first non null values.

select nullif(id,name) as
nullif_value from childrens; -- it will return null if both values are equal.