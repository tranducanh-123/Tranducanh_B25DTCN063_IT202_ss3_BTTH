create database b5;
use b5 ;
create table product(
Masanpham varchar(50) primary key,
SanPham varchar(100),
size varchar(50),
Gia decimal check(gia>=0)
);
insert into product(Masanpham,SanPham,size,Gia)
values 
('P01', 'Áo sơ mi trắng', 'L', 250000),
('P02',' Quần Jean xanh', 'M', 450000),
('P03', 'Áo thun Basic',' XL', 150000),
('P04',' Áo hoodie', NULL, 0);

update product
set Gia = 400000
where Masanpham ='P02';
set Sql_safe_updates = 0;
update product
set Gia = Gia *1.1;

delete from product
where  Masanpham ='P03';


SELECT SanPham, size 
FROM product
ORDER BY SanPham;

select * from  product where Gia > 300000;

