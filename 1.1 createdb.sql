use cpha;

create table products
(product_id int primary key,
name varchar(40),
category varchar(40),
unit_price decimal(10,2)
);

create table orders
(order_id int primary key,
order_date date,
customer_id int,
product_id int,
quantity int check(quantity>0),
constraint fk_customer foreign key (customer_id) references customers(customer_id),
constraint fk_product foreign key (product_id) references products(product_id)
);

