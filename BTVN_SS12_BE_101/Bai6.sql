create table accounts (
    account_id serial primary key,
    account_name varchar(50),
    balance numeric check (balance >= 0)
);

insert into accounts (account_name, balance)
values 
('nguoi a', 1000),
('nguoi b', 500);


begin;
update accounts set balance = balance - 200 where account_id = 1;
update accounts set balance = balance + 200 where account_id = 2;
commit;
select * from accounts order by account_id;


begin;
update accounts set balance = balance - 5000 where account_id = 1;
update accounts set balance = balance + 5000 where account_id = 2;
rollback;
select * from accounts order by account_id;