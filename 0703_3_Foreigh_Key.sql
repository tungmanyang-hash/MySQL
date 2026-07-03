-- Foreigh Key 外來鍵(指向) p89
-- 增加資料庫的運作效率
create database social_media_app;
use social_media_app;

create table users(
id int not null primary key auto_increment,
user_name varchar(200)
);

-- insert data
insert into users(user_name)
values
('Amanda'), ('Brian'), ('Cally'), ('Daniel'), ('Edward');

select * from users;

create table photos(
id int not null primary key auto_increment,
photo_url varchar(200),
user_id int,
foreign key (user_id) references users(id)
);
-- referneces 在創建表格時，就必須一並加上

-- check table settings
desc photos;

-- insert data
insert into photos(photo_url, user_id)
values('https://123456.png', 1);

select * from users;
select * from photos;

-- p93 <<假設場景>> # 1 insert users table內沒有的 user_id
insert into photos(photo_url, user_id)
values('https://123456.png', 7);
show warnings;
-- 外來鍵約束 Foreigh key constraint 
-- Cannot add or update a child row: a foreign key constraint fails (`social_media_app`.`photos`, CONSTRAINT `photos_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`))
-- ^ 要指向的話，user_id 會受被指向的欄位的約束，(photo table)不可以 insert (users table)沒有出現過的 user_id ( 如：user_id = 7 會無法 insert )

-- <<假設場景>> # 2 insert data with non-existed user_id
insert into photos(photo_url, user_id)
values('https://123456.png', null);
-- insert data with non-existed user_id
-- 除非 data 不存在，就可以是 null 

-- 刪除的約束模式 p94
# delete 的約束模式一開始就要跟表格一起建立

-- restrict --> 為 MySQL 的預設刪除約束模式
# 刪除 user id = 1
delete from users where id = 1;
show warnings;
-- Cannot delete or update a parent row: a foreign key constraint fails (`social_media_app`.`photos`, CONSTRAINT `photos_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`))
drop table users;
show warnings;
-- Cannot drop table 'users' referenced by a foreign key constraint 'photos_ibfk_1' on table 'photos'.
-- 已有外來鍵限制了，只要有被指向，原表格就不可以刪除
-- photo table 要先被 drop，users table 才可以刪除

-- p95 cascade --> 及聯模式 
# 被指向使用者 (users 4) 被刪除 + 指向資料 (photo_02 的 4) 也會一併被刪除
create table photos_02(
id int primary key auto_increment,
photo_url varchar(200),
user_id int,
foreign key(user_id) references users(id) on delete cascade
);
insert into photos_02(photo_url, user_id)
values
('https://50vO5C2qYeQBPfvV.png', 1), ('https://9939P61ncLk0zT7l.png', 1),
('https://IDiRYiItNd5TC2h9.png', 2), ('https://LsrdCdC0dhjrjteg.png', 2),
('https://TKHN7Fnmeoepeahw.png', 3), ('https://ajG9183iiGYHoReq.png', 3),
('https://edJKy1VdLkZ8wv5W.png', 4), ('https://nbiLUDgfCwI4ubWE.png', 4),
('https://pfhednPD67rDnreQ.png', 5), ('https://uxlInX2oBS6YtBiG.png', 5);
select * from photos_02;
select * from users;

-- delete user id = 4
delete from users where id = 4;
# photos_02(user_id 4 的欄位都被刪除了)



-- p97 set null  
-- 資料保留，
create table photos_03(
id int primary key auto_increment,
photo_url varchar(200),
user_id int,
foreign key(user_id) references users(id) on delete set null
);
insert into photos_03(photo_url, user_id)
values
('https://50vO5C2qYeQBPfvV.png', 1), ('https://9939P61ncLk0zT7l.png', 1),
('https://IDiRYiItNd5TC2h9.png', 2), ('https://LsrdCdC0dhjrjteg.png', 2),
('https://TKHN7Fnmeoepeahw.png', 3), ('https://ajG9183iiGYHoReq.png', 3),
('https://edJKy1VdLkZ8wv5W.png', 4), ('https://nbiLUDgfCwI4ubWE.png', 4),
('https://pfhednPD67rDnreQ.png', 5), ('https://uxlInX2oBS6YtBiG.png', 5);

select * from photos_03;
select * from users;
show warnings;
-- Cannot add or update a child row: a foreign key constraint fails (`social_media_app`.`photos_03`, CONSTRAINT `photos_03_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL)
-- 如果刪除 users 的 4 後，還想 insert photo_03 的 user_id 4 ，則會報錯無法 insert，因為users 的 4 已被刪除
-- 因為 user_id 4 已經不存在了，所以無法輸入資料

-- delete user id = 5
delete from users where id = 5;

select * from users;