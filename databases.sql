show databases;
create database employee3;
use employee3;
CREATE TABLE employee3 (
    e_id INT PRIMARY KEY,
    e_name VARCHAR(50),
    branch VARCHAR(50),
    branch_id INT,
    salary int,
    address VARCHAR(100)
);
show tables;
INSERT INTO employee3 (e_id, e_name, branch, branch_id, salary, address) VALUES
(1, 'Arun Kumar', 'IT', 101, 50000, 'Chennai'),
(2, 'Divya R', 'HR', 102, 42000, 'Coimbatore'),
(3, 'Rahul S', 'Finance', 103, 55000, 'Madurai'),
(4, 'Nivetha', 'IT', 101, 48000, 'Trichy'),
(5, 'Karthik', 'HR', 102, 43000, 'Salem'),
(6, 'Priya M', 'Marketing', 104, 46000, 'Erode'),
(7, 'Vignesh', 'Finance', 103, 51000, 'Chennai'),
(8, 'Aishwarya', 'IT', 101, 47000, 'Madurai'),
(9, 'Manoj', 'Marketing', 104, 44000, 'Coimbatore'),
(10, 'Sowmya', 'HR', 102, 40000, 'Trichy'),
(11, 'Sathish', 'IT', 101, 52000, 'Salem'),
(12, 'Lakshmi', 'Finance', 103, 53000, 'Chennai'),
(13, 'Gokul', 'Marketing', 104, 45000, 'Erode'),
(14, 'Meena', 'HR', 102, 41000, 'Madurai'),
(15, 'Ramesh', 'IT', 101, 49000,'Trichy');
select * from employee3;

show databases;
use employee_data;
show tables;

select * from employee_data;
select * from new_branch;
drop procedure getbranches;

delimiter //
create procedure getbranches()
begin 
	 select * from employee3;
end//	
delimiter ;

call getbranches();
drop procedure getbranches;
drop procedure if exists getbranches;

-- // $$

delimiter //
create procedure getdatas()
begin
	select * from branch_table;
end //

delimiter ;

call getdatas();

drop procedure getdatas;
drop procedure if exists getdatas;

select count(emp_id) from employee_table;



-- variables in mysql 

delimiter $$
create procedure employeecount()
begin
	declare total int default 0; -- otherwise null
    declare x float default 0.0;
    set total = 10;
    select total;
    set x= 1.0;
    select x;
end $$	
delimiter ;
call employeecount();

drop procedure employeecount;

delimiter $$
create procedure employeecount()
begin
	declare total int default 0;
    select count(e_id) into total from employee3;
    select total;
end $$ 
delimiter ;

call employeecount();
drop procedure employeecount;
/*
parameters

in
out
inout

*/

delimiter $$
create procedure employee(in jdesc varchar(10))
begin
	declare total int default 0;
    select count(e_id) into total from employee3 where branch = jdesc;
    select total;
end $$
delimiter ;

select * from employee3;

call employee('HR');
call employee('IT');
call employee('MARKETING');
call employee('FINANCE');
-- -------------------------------------------------------------------------------------
drop procedure if exists employeecount;
delimiter $$
create procedure employeecount(in jdesc varchar(10),out total int)
begin
    select count(e_id) into total from employee3 where branch = jdesc;
end $$
delimiter ;

call employeecount('HR',@total);
select @total;
call employeecount('IT',@total);
select @total;
drop procedure if exists employeecount;
-- -----------------------------------------------------------------------
delimiter $$
create procedure IncrCounter(inout counter int,in incr int)
begin
	set counter = counter + incr;
end $$
delimiter ;

set @counter=5;

call IncrCounter(@counter,2);
select @counter; -- 7

call IncrCounter(@counter,3);
select @counter; -- 10