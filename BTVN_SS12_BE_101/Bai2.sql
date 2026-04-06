create table products (
    product_id serial primary key,
    name varchar(50),
    stock int
);

create table sales (
    sale_id serial primary key,
    product_id int references products(product_id),
    quantity int
);

insert into products (name, stock) 
values 
('điện thoại', 10), 
('máy tính bảng', 5);


create or replace function check_stock_before_sale()
returns trigger as $$
declare
    current_stock int;
begin
    select stock into current_stock
    from products
    where product_id = new.product_id;
    if new.quantity > current_stock then
        raise exception 'lỗi: không đủ hàng! số lượng muốn bán (%) lớn hơn tồn kho hiện tại (%)', new.quantity, current_stock;
    end if;
    return new;
end;
$$ language plpgsql;

create trigger trigger_check_stock
before insert on sales
for each row
execute function check_stock_before_sale();



insert into sales (product_id, quantity) values (1, 3);

insert into sales (product_id, quantity) values (2, 8);