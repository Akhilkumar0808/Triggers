use 46rdb;
use 46rdb;


CREATE TABLE Sweet (
    sweet_id INT PRIMARY KEY,
    sweet_name VARCHAR(50),
    price DECIMAL(6,2)
);
INSERT INTO Sweet VALUES
(1, 'Gulab Jamun', 25.00),
(2, 'Rasgulla', 20.00),
(3, 'Kaju Katli', 45.00),
(4, 'Laddu', 15.00),
(5, 'Jalebi', 18.00),
(6, 'Barfi', 30.00),
(7, 'Soan Papdi', 22.00),
(8, 'Peda', 28.00),
(9, 'Mysore Pak', 35.00),
(10, 'Cham Cham', 26.00),
(11, 'Malai Sandwich', 40.00),
(12, 'Rabri', 32.00),
(13, 'Balushahi', 24.00),
(14, 'Kheer', 27.00),
(15, 'Milk Cake', 33.00);
select * from sweet;

delimiter $$
create procedure getswt(in sid int,out sname varchar(20))
begin
select sweet_name into sname from sweet
where sweet_id=sid;
end $$
delimiter ;

set @sname='';
call getswt(13,@sname);

select @sname as output;

delimiter //
create procedure getswtdetails(inout sname varchar(20))
begin 
select sweet_id into sname from sweet
where sweet_name =sname;
end //
delimiter ;
select * from sweet;

set @sname='Rasagulla';
call getswtdetails(@sname);
select @sname;

delimiter //
create procedure pn(in sid int,out sname varchar(20),inout gsname varchar(20))
begin 
select sweet_name into sname from sweet
where sweet_id=sid;
select sweet_id into gsname from sweet
where sweet_name=gsname;
end //
delimiter ;

set @sid='';
set @sname='';
set @gsname='Gulab Jamun';
call pn(1,@sname,@gsname);
select @sname,@gsname;

delimiter //
create procedure getSweetPrice(inout sname varchar(50),
    out sprice decimal(6,2))
begin
    select price into sprice
    from sweet
    where sweet_name = sname;
    set sname = UPPER(sname);
end //
delimiter ;

set @sname='Rabri';
call getSweetPrice(@sname, @sprice);
select @sname as Sweet_Name, @sprice as Sweet_Price;




create table prodect(pid int primary key,
stock int);

create table order_details(oid int primary key,
quantity int,
pid int,
foreign key(pid) references prodect(pid));
insert into prodect values(1,100);
insert into prodect values(2,200);
insert into prodect values(3,50);
insert into prodect values(4,150);
select * from prodect;
insert into order_details values(1,50,1);
insert into order_details values(2,50,1);
insert into order_details values(3,70,2);
insert into order_details values(4,50,2);
insert into order_details values(5,40,3);
insert into order_details values(6,30,4);
select * from order_details;

delimiter //
create trigger prodect_update
after insert on order_details
for each row 
begin 
update prodect
set stock=stock-new.quantity
where pid=new.pid;
end //
delimiter ;

insert into order_details values(7,20,2);


show tables;
 select * from order_details;
 
 delimiter //
create trigger prodect_restore
after delete on order_details
for each row 
begin 
update prodect
set stock=stock-old.quantity
where pid=old.pid;
end //
delimiter ;

delete from order_details
where oid=7;
delete from order_details
where oid=5;
select * from prodect;
select * from order_details;