-- Create database
Create database	Retail_store;

-- Use Database
USE Retail_store;

-- Create Tables

# Table 1 : Customers

Create Table Customers (
customer_id int primary key auto_increment,
name varchar(100) not null,
email varchar(100) not null unique,
phone varchar(15),
created_at datetime default current_timestamp
);

# Table 2 : Products

create table Products (
product_id int primary key auto_increment,
name varchar(100) not null,
category varchar(50) not null,
price decimal(10,2) not null,
stock_quantity int not null default 0,
added_on datetime default current_timestamp
);


# Table 3 : Orders
-- order_id, customer_id, order_date, status, total_amount
Create Table orders (
order_id int primary key auto_increment,
customer_id int,
order_date datetime default current_timestamp,
status varchar(20) default "Pending",
total_amount decimal(10,2),
foreign key (customer_id) references customers(customer_id)
);

# Table 4 :  Order_items
-- order_item_id, order_id, product_id, quantity, item_price
Create table order_items (
order_item_id int primary key auto_increment,
order_id int,
product_id int,
quantity int not null check (quantity > 0),
item_price decimal(10,2) not null,
foreign key (order_id) references orders(order_id),
foreign key (product_id) references products(product_id)
);
