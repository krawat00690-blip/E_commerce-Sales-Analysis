------- Create Database----------

create database E_commerce

use E_commerce

------- Create Schema ----------

create schema Sales

-----------Tables - 1 ---------------

create table sales.Users
(
User_id int primary key identity(1,1),
User_name varchar(50),
Gender varchar(20),
Occupation varchar(50),
Country varchar(50)
);

-----------Tables - 2 ---------------

create table sales.companies
(
Company_id int primary key identity(1,1),
Company_name varchar(30),
Company_email varchar(90) not null,
Company_years int,
Company_address varchar(50),
Country varchar(50)
);

drop table sales.companies
--------------- Table - 3 ------------------
create table sales.products
(
Product_id int primary key identity(1,1),
Product_name varchar(80),
Stock_Quantity int,
Company_id int,
Category_id int,
Product_price decimal(10,2),
Product_date date,


foreign key(Company_id)
references sales.companies(Company_id),

foreign key(Category_id)
references sales.category(Category_id)
);

drop table sales.products
-------------- Table - 4 -----------------

create table sales.category
(
Category_id int primary key identity(1,1),
Category_name varchar(30)
);

------------ Table -5 ------------------------

create table sales.orders
(
Order_id int primary key identity(1,1),
User_id int,
Order_date date,
Payment_method varchar(30),
Order_status varchar(30),

foreign key(User_id)
references sales.users(User_id)
);



------------- Table -6  -----------------

create table sales.Orders_details
(
Order_detail_id int primary key identity(1,1),
Order_id int,
Product_id int,
Quantity int,
Unit_price decimal(10,2),
Discount decimal(10,2),

foreign key(order_id)
references sales.orders(Order_id),

foreign key(product_id)
references sales.products(Product_id)
);


drop table sales.Orders_details












create table sales.Transactions
(
Transaction_id int primary key identity(101,1),
Payment_method varchar(30),
Product_id int,
Category_id int,
Dividend float,
Transaction_type varchar(30)
);








