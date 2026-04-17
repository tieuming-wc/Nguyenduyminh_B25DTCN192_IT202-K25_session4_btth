create database ShopManager;
use ShopManager;

create table Categories (
	categoryId int primary key,
    categoryName varchar(200)
);

create table Products (
	product_id int primary key,
	product_name varchar(220),
	price decimal(10,2),
	stock int not null,
	category_id int not null
);

insert into Products (product_id, product_name, price, stock, category_id)
values
('01', 'iPhone 15', 25000000, '10', '1'),
('02', 'Samsung S23', 20000000, '5', '1'),
('03', 'Áo sơ mi nam ', 500000, 50, 2),
('04', 'Giày thể thao ', 1200000, 20, 2);

insert into Categories (categoryId, categoryName)
values 
('1', 'Điện tử'),
('2', 'Thời trang');

update Products
set price = 26000000
where product_name = 'iPhone 15';

set sql_safe_updates = 0;
update Products
set stock = stock + 10
where category_id = 1;

delete from Products
where product_id = '04';

delete from Products
where price < 1000000;

select * from Products;

select * from Products
where stock > 15;

select * from Products
where price > 1000000 and price < 25000000;

select * from Products
where product_name <> 'iPhone 15' and stock > 0;

select * from Products
where category_id <> 1 and price > 500000;

