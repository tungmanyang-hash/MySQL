-- primary key p65
-- primary key 預設為 not null 屬性 (預設是 1 ，但可自訂義)，且 Primary key 不可為重複的值。輸入時不需於前後添加雙引號。
-- 主鍵的設置有助於增加資料的鑑別度與可讀程度
create table cars_04(
car_id int primary key, 
car_brand varchar(100) ,
car_color varchar(100) ,
car_sale_price int
 );
 
 desc cars_04;
 select * from cars_04;
 
 insert into cars_04(car_id, car_brand, car_color, car_sale_price)
 values(1, 'Luxgen', 'pink', 320000);
 
 -- p67 
 -- Primary key 不可為重複的值
 insert into cars_04(car_id, car_brand, car_color, car_sale_price)
 values(1, 'Luxgen', 'green', 320000);
 
 -- Primary key 預設為 not null 屬性
 insert into cars_04(car_id, car_brand, car_color, car_sale_price)
 values('Luxgen', 'green', 320000);
 
 insert into cars_04(car_id, car_brand, car_color, car_sale_price)
 values(2, 'Luxgen', 'green', 320000);
 
 -- Auto Increment p68
 -- 自動增加主鍵值。欄位名稱/資料型別順序需固定(car_id int 這兩個順序需固定)，其他屬性前後順序沒有規定。
 create table cars_05(
car_id int primary key auto_increment, 
car_brand varchar(100) ,
car_color varchar(100) ,
car_sale_price int
 );
 
 desc cars_05;
 select * from cars_05;
 
 -- auto increment 設置好後，insert into 值時>>不需要打出 id 欄位
 -- *3
 insert into cars_05(car_brand, car_color, car_sale_price)
 values('Luxgen', 'blue', 280000);
 
-- p67 auto increment 設置好後被中斷的話，只會從最後自動增值。
-- 1-3 中間手動再增加主鍵值 5566-5567 (yellow-perpule)，再手動增加主鍵值 4 (black)，最後不輸入主鍵值直接輸入資料，主鍵值會帶入 5568 (red)
insert into cars_05(car_id, car_brand, car_color, car_sale_price)
values(5566, 'Luxgen', 'yellow', 260000);
insert into cars_05(car_brand, car_color, car_sale_price)
values('Luxgen', 'perpule', 260000);
insert into cars_05(car_id, car_brand, car_color, car_sale_price)
values(4, 'Luxgen', 'black', 220000);
insert into cars_05(car_brand, car_color, car_sale_price)
values('Luxgen', 'red', 260000);

select * from cars_06;

-- p70 primary key 預設是 1 ，可自訂義。但須於表格建立後才能設定。
-- alter 修改的是 "設定"，不是"值 value"
 create table cars_06(
car_id int primary key auto_increment, 
car_brand varchar(100) ,
car_color varchar(100) ,
car_sale_price int
 );

select * from cars_06;

alter table cars_06 auto_increment = 101;
insert into cars_06(car_brand, car_color, car_sale_price)
values('Luxgen', 'red', 260000);


select * from cars_05;

-- auto increment test(cars_05)
-- auto increment 只能往下繼續，不能往上修改：5570>5571
alter table cars_05 auto_increment = 5570;
insert into cars_05(car_brand, car_color, car_sale_price)
values('Luxgen', 'pink', 260000);

-- Unique key p71
-- 特殊鍵與主鍵一樣值不可重複
create table user_account(
user_id int primary key auto_increment,
user_name varchar(80) not null unique,
user_password varchar(80) not null
);

desc user_account;

select * from user_account;

--  user_name 不可重複，因為建立表格時，已將 user_name 設為 unique
insert into user_account(user_name, user_password)
values('ilone', 5566);
show warnings;
-- Duplicate entry 'ilone' for key 'user_account.user_name'

-- 而 user_name 不使用 auto-increment(自動增加主鍵值) 是因為 user_name 不太可能是數字，自然也沒有必要
select * from user_account;

-- p72 為甚麼 user_id 會跳過 "2"
-- 要 insert user_id 2 時報錯，再次成功輸入會 user_id 會變成 3。系統會記錄輸入的每一筆資料，沒有成功輸入的報錯也會計算。
insert into user_account(user_name, user_password)
values('ilonehate', 5566);

-- p73 practice 
create table my_product(
product_id int primary key auto_increment,
product_name varchar(80),
product_price int);
desc my_product;

alter table my_product auto_increment = 21;

select * from my_product;

insert into my_product(product_name, product_price)
values
('ilonehate', 3000), 
('ilonehate', 3000), 
('ilonehate', 3000), 
('ilonehate', 3000), 
('ilonehate', 3000), 
('ilonehate', 3000);
show warnings;
-- Table 'my_database.user_product' doesn't exist