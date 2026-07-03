-- table
use my_database;

-- 可以用中文建立表格或命名，但不建議這樣操作

-- p49 create table
create table members(
member_id int,
member_name varchar(100),
member_gender varchar(20),
member_age int
);

-- read the table
-- * 表示全部的意思
select * from ;


-- p50 check table setting
#1
show columns from members;
#2
describe members;
#3
desc members;

-- drop table
drop table members;


-- p51 practice
create table player_02(
player_id int,
player_name varchar(100),
player_age int,
player_salay int,
player_team varchar(600)
);
desc player_02;

-- p52 show warnings;

create table members(
member_id int,
member_name varchar(100),
member_gender varchar(20),
member_age int
);
-- p53 insert data 一次新增多筆
insert into members(member_id, member_name, member_gender, member_age)
values
(2, 'Maria', 'Female', 21),
(3, 'Gregory', 'Male', 35),
(4, 'Scott', 'Female', 39);
select * from members;

-- p54 practice
create table employee(
employee_id int,
employee_name varchar(100),
employee_age int,
employee_salay int,
employee_department varchar(600)
);
insert into employee(employee_id, employee_name, employee_age, employee_salay, employee_department)
values
(1, 'Tim', 39, 100000, 'Sales'),
(2, 'Danny', 27, 33000, 'Accounting'),
(3, 'Wilson', 33, 42000, 'Administration'),
(4, 'Elizabeth',22, 29000, 'Accounting');
select * from employee;
show warnings;