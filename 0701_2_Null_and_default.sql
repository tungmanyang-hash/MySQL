show databases
--  null & default
desc employee;

insert into employee(employee_id, employee_name)
values(66, '阿明');

select * from employee;

-- p56 not null 意為必填項目
create table cars(
car_brand varchar(100) not null,
car_color varchar(100) not null,
car_sale_price int
);

desc cars;

insert into cars(car_brand, car_sale_price)
values('Luxgen')

-- p58-59 一次 insert 多筆資料時，null 無法留空，必須有資料 insert。
-- 而可以空格處 (不是 not null的項目) 填寫 null，即可 insert 資料
insert into cars(car_brand, car_color, car_sale_price)
values
('Luxgen', 'Black', 380000),
('Luxgen', 'Red', null); 

select * from cars;

-- default
-- 設定 default 意為，有沒有填寫都沒關係
create table cars_02(
car_brand varchar(100) not null default'unknow',
car_color varchar(100) not null default 'unknow',
car_sale_price int default 50000
);
desc cars_02

-- p60

-- p61
insert into cars_02(car_color)
values('black');
use my_database;
-- null with default
create table cars_03(
car_brand varchar(100) default'unknow',
car_color varchar(100) default 'unknow',
car_sale_price int default 50000
);
desc cars_03;
select * from cars_03;

#1
insert into cars_03(car_brand, car_color, car_sale_price)
values(null, 'black', null);

#2
insert into cars_03


-- not null >> default >> 
-- p63 練習題寫完。練習如何一次 insert 4筆資料。最後做完應有 8 筆資料
insert into cars_03(car_brand, car_color, car_sale_price)
value
('Toyota', null, default),
('Honda', null, default);

-- 老師出的承上題
insert into cars_03(car_brand, car_color, car_sale_price)
value
(null, 'black', null),
(default, 'black', default),
('Toyota', null, default),
('Honda', null, default);
