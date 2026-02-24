create database Student
use Student


create table employees(
    employee_id int primary key, 
    name varchar(50),
    salary decimal(10,2),
    
);



alter table employees add hDate date ;
GO

insert into employees values 
(1, 'ahmed sayed', 13.5, '2026-02-01'),
(2, 'ali sayed', 15.5, '2026-02-01'),
(3, 'mohammed sayed', 12.5, '2026-02-01'),
(4, 'waled saied', 11.5, '2026-02-01'),
(5, 'retal sayed', 10.5, '2026-02-01');
GO
update employees 
set salary = 15000 
where employee_id = 3;
GO
select * from employees;

select hDate
from employees
order by  hDate asc

alter table employees add total_leisure_time decimal (10,2);
alter table employees add social_media_hours decimal(10,2);
alter table employees add gaming_hours decimal(10,2);
alter table employees add screen_time_hours decimal(10,2);
GO

update employees 
set social_media_hours = 2.5, 
    gaming_hours = 1.0, 
    screen_time_hours = 3.0
where employee_id = 3;
GO

update employees
set total_leisure_time = social_media_hours + gaming_hours + screen_time_hours
where employee_id = 3;
GO

select employee_id, name, total_leisure_time from employees;

select * from employees
