create table products (
    product_id serial primary key,
    name varchar(50),
    price numeric(10,2)
);

create table orders (
    order_id serial primary key,
    product_id int references products(product_id),
    quantity int,
    total_amount numeric(10,2)
);

create or replace function calculate_total_amount()
returns trigger as $$
declare
    product_price numeric(10,2);
begin
    select price into product_price
    from products
    where product_id = new.product_id;
    new.total_amount = new.quantity * product_price;
    
    return new;
end;
$$ language plpgsql;
create trigger trigger_calculate_total
before insert on orders
for each row
execute function calculate_total_amount();


insert into products (name, price) 
values 
('áo thun', 150.00),
('quần jean', 300.00),
('giày thể thao', 500.00),
('mũ lưỡi trai', 80.00),
('balo laptop', 450.00);
insert into orders (product_id, quantity) 
values 
(1, 2), 
(2, 3),  
(3, 1),  
(4, 5),  
(5, 2); 


select 
    o.order_id,
    p.name as product_name,
    p.price as unit_price,
    o.quantity,
    o.total_amount
from orders o
join products p on o.product_id = p.product_id
order by o.order_id;