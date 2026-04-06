create table employees (
    emp_id serial primary key,
    name varchar(50),
    position varchar(50)
);

create table employee_log (
    log_id serial primary key,
    emp_name varchar(50),
    action_time timestamp
);

insert into employees (name, position) 
values 
('nguyen van a', 'nhan vien'),
('tran thi b', 'quan ly'),
('le van c', 'nhan vien'),
('pham thi d', 'nhan vien'),
('hoang van e', 'pho phong'),
('vu thi f', 'ke toan'),
('do van g', 'bao ve'),
('ngo thi h', 'nhan su');


create or replace function log_employee_update()
returns trigger as $$
begin
    insert into employee_log (emp_name, action_time)
    values (new.name, current_timestamp);
    
    return new;
end;
$$ language plpgsql;

create trigger trigger_after_employee_update
after update on employees
for each row
execute function log_employee_update();


update employees 
set position = 'truong phong' 
where emp_id = 3;

update employees 
set position = 'chuyen vien' 
where position = 'nhan vien';


select * from employees order by emp_id;
select * from employee_log order by log_id;