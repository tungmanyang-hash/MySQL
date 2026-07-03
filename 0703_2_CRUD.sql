-- CRUD p74
-- CRUD 是指對 "值" 的 "新增" "查詢" "改正" "刪除"
create table player(
player_id int not null primary key auto_increment,
player_name varchar(50),
player_position varchar(50),
player_age int
);

insert into player(player_name, player_position, player_age)
values
('Bobby', 'INF', 23),
('Luis', 'P', 30),
('Jonah', 'C', 28),
('Framber', 'P', 30),
('Pete', 'P', 27),
('Matt', 'INF', 29),
('Corbin', 'OF', 23),
('Juan', 'OF', 28);

-- select
select * from player;

-- p77 select

-- " * " 是指全部表格，資料量大時要謹慎使用。* 可填寫欄位
select * from player;

-- 可只檢查單一欄位
select player_name from player;
select player_age from player;

-- p78 可同時檢查負數個欄位的資料(用逗號隔開) 
select player_name, player_age from player;

-- 比較兩種資料的呈現方式
-- >> 附上主鍵 + 只附上要查看的欄位，閱讀起來較清楚易讀: #2
#1
select player_position, player_age, player_name from player;

#2
select player_id, player_name, player_age from player;

-- Where p79
-- 設欄位條件來"查詢"，縮小查詢結果來顯示。沒有對表格修改

-- 在所有表格查詢 23 歲的球員
select * from player
where player_age = 23;

-- 在姓名欄位跟年齡欄位查詢 23 歲的球員
select player_name, player_age from player
where player_age = 23;

-- p80
select * from player where player_age > 28; # 不含 28 歲
select * from player where player_age >= 28;

select * from player where player_age < 28; # 不含 28 歲
select * from player where player_age <= 28;

select * from player where player_name = 'Corbin' ;
select * from player where player_name = 'corbin';
# 文字型別前後要加引號，大小寫無區別( case insensitive )。
# 引號內文字需與資料一致(除了大小寫)，但 空格 或是 typo 就無法查到

-- p81 使用兩個或兩個以上條件來執行 where 查詢
-- and 且
# 條件一 >> 在 選手表格 查看 在'P'位置的選手
select * from player where player_position = 'P';
# 條件二 >> 在選手表查看 年齡 < 28 的選手
select * from player where player_age < 28;
# 合併 條件一 & 條件二 >> 在選手表查看 在'P'位置 且 年齡 < 28 的選手
select * from player where player_position = 'P' and player_age < 28;

-- or 
-- 在姓名欄位查看名為 'Corbin' 跟 'Bobby' 的選手
select * from player where player_name = 'Corbin' or player_name = 'Bobby' ;

-- between 使用三個條件查詢
-- find age 27~29 & postion = P
# 沒有使用 between
select * from player where player_age >= 27;
select * from player where player_age <= 29;
select * from player where player_position = 'P';

select * from player where player_age >= 27 and player_age <= 29 and player_position = 'P';

# 使用 between
select * from player where player_age between 27 and 29;
select * from player where player_age between 29 and 27; #(no data)
# between 值1 and 值2。( 值2 通常會比 值1 大，不然可能會搜索不到結果，如:82)

select * from player where player_age between 27 and 29 and player_position = 'P';
select * from player where (player_age between 27 and 29) and (player_position = 'P');
# 加括弧會條件較清楚易讀，但不論有沒有括弧程式碼都是正確的，都可以跑出結果

-- p82 practice 

create table grocery(
grocery_id int primary key auto_increment,
grocery_name varchar(200),
grocery_catagary varchar(80),
grocery_reserves int
);
desc grocery;

insert into grocery(grocery_name, grocery_catagary, grocery_reserves)
values
('Beef', 'Meat', 13), 
('Milk', 'Dairy', 15),
('Spinach', 'Vegetables', 20),
('Cheese', 'Dairy', 5),
('Pork', 'Meat', 8),
('Beer', 'Beverage', 60),
('Cabbage', 'Vegetables', 21),
('Lamb', 'Meat', 16);

select * from grocery;

# 1
select grocery_name, grocery_catagary, grocery_reserves from grocery;

# 2
select grocery_id, grocery_name from grocery 
where grocery_id between 3 and 7 ;

# 3 
select grocery_id, grocery_name, grocery_catagary from grocery where grocery_catagary = 'Meat';

-- Alises 別名 (名稱替代) p83
-- 可把欄位名稱 "暫時" 改變成易讀的名稱，但是並沒有修改欄位本身設定
-- 因此 ** 使用select 查看表格時，不可使用別名搜尋 **
-- 中文也可以，若想要添加空格，需要暫時名稱前後添加引號
select player_name, player_position, player_age from player;
select player_name as '球員 名稱', player_position as 球員守衛, player_age as 球員年齡 from player;

-- as 是可以省略不打的
select player_name '球員 名稱', player_position 球員守衛, player_age 球員年齡 from player;

-- Update 改正(更新) p84
-- 修正的是表格的 "值"，須小心使用，表格很可能無法復原
-- 最好先找到要修正的欄位，再修正

select * from player;

-- 把 'P'變成 'Pitcher'
-- 找到 player 表格的守備位置為 'P'的選項
select * from player where player_position = 'P';

# update player set player_position = 'Pitcher';
# 以上程式碼是錯的，全部 player_position 都會被修正為 'Pitcher'
# 上方是 p85的<<假設情境>>的結果

update player set player_position = 'Pitcher' where player_position = 'P';
# 以上才是正確的，需要設定 where 以後的其他條件
-- 接下來如果要找到 player 表格的守備位置為 'P'的選項，須將'P'改為'Pitcher'

-- p85
-- Pete Pitcher --> OF
update player set player_position = 'OF' where player_name = 'Pete';
-- 或是  update player set player_position = 'OF' where player_id = 5;

select * from player;

-- p86 practice
# 1
update player set player_age = 26 where player_id = 1;
select player_name, player_age from player
where player_id = 1;

# 2
update player set player_name = 'Jonathan' where player_id = 3;
select player_name, player_age from player
where player_id between 1 and 3 and player_age <= 28;

#老師解法
select player_name, player_age from player where player_id = 1 and player_id = 3; #(X，會選出全部表格)
select player_name, player_age from player where player_id = 1 or player_id = 3; #(O)

-- Delete刪除 p87

# 先找出 'Jonathan'
select * from player where player_name = 'Jonathan';
# delete from player;  >> 刪除表格內的所有資料，表格結構跟標題還是在的，如果再次使用 insert 功能， user_id 會從上次刪除的下一次序開始
# delete from player; 是 p88 <<假設情境>>結果
delete from player where player_name = 'Jonathan';
select * from player;

# alter table setting (補充，課本沒有)
-- 更改 table 名稱
select * from employee; # 因為 members 這個表格被更改表格名稱了，所以用 select 找原本表格名稱會無法找到，需要輸入新的表格名稱來 select
alter table employee rename 員工表;
select * from 員工表;

# rename column name
-- 更改欄位名稱 *** 欄位名稱後方也要記得加上該欄位的"資料型別" (員工年齡 int) ***
select * from members;
alter table members change column member_age 員工年齡 int;
select * from members;