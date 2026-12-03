use sjd_hospital;

select*from bills;

alter table bills
add column doctor_id int;

update bills
set doctor_id = 6
where id=2;

alter table bills 
add constraint fk_doctor_id
foreign key (doctor_id) references employees (e_id);

select* from employees;

delete from employees
where e_id =2;

-- on delete cascade
-- on delete set null

alter table bills
drop constraint fk_doctor_id;

alter table bills 
add constraint fk_doctor_id
foreign key (doctor_id) references employees (e_id)
 on delete set null;
 
 alter table bills 
add constraint fk_doctor_id
foreign key (doctor_id) references employees (e_id)
 on delete cascade;







