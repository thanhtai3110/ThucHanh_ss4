create database ShopManager;
use ShopManager;

create table Categories (
		category_id int primary key,
		category_name varchar(100) not null
        );
      
create table Products(
		product_id int primary key,
		product_name varchar(100) not null,
		price decimal,
		stock int, 
        category_id int,
        FOREIGN KEY (category_id) REFERENCES Categories(category_id)
		);
-- THEM 
insert into Categories(category_id,category_name)
values
(1,'Điện tử'),
(2,'Thời trang');
insert into Products (product_id,product_name,price,stock,category_id)
values
(1,'iPhone15',25000000,10,1),
(2,'Samsung S23',20000000,5,1),
(3,'Áo sơ mi nam',500000 ,50,2),
(4,'Giày thể thao',1200000,20,2);
-- Cap Nhat
update Products 
set price = 26000000
where product_id = 1;
update Products
set stock = stock + 10
where category_id = 1;
-- xoa 
delete from Products
where  product_id = 4;

delete from Products
where price <  1000000 and product_id > 0;
-- truy van 
select * from Products;
select stock > 15
from Products;
SELECT *
FROM Products
WHERE price BETWEEN 1000000 AND 25000000;
SELECT *
FROM Products
WHERE name <> 'iPhone 15'
  AND stock > 0;
SELECT *
FROM Products
WHERE category_id <> 1
  AND price > 500000;
