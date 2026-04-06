create or replace function update_stock_after_sale()
returns trigger as $$
begin
    update products
    set stock = stock - new.quantity
    where product_id = new.product_id;
    
    return new;
end;
$$ language plpgsql;

create trigger trigger_update_stock
after insert on sales
for each row
execute function update_stock_after_sale();


insert into sales (product_id, quantity) values (1, 2);
insert into sales (product_id, quantity) values (2, 10);
select * from products order by product_id;