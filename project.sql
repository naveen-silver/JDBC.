create database busbooking;
use busbooking;
create table user_details(
user_ID varchar(20)unique,
name varchar(20),
Email_ID varchar(30),
Phone_no int,
primary key(Email_ID));
select*from user_details;
alter table user_details
modify column Phone_no varchar(30);
insert into user_details(
user_ID,name,Email_ID,Phone_no)value(
'PT@C01','Naveen','123@abc','1234567890'),(
'PT@C02','beluran','bel@def','9345678311'),(
'PT@C03','pettaiyan','pet@ghi','8567452891');
use busbooking;
create table servies(
ID varchar(30)unique,
name varchar(30),
description varchar(30),
price int) ;
insert into servies(ID,name,description,price)value(
'bus1','PT','sleeper',243),(
'bus2','SVT','Ac Coach',540),(
'bus3','RajanRajan','Non Ac',345),(
'bus4','SNB','Non Sleeper',200);
select*from servies;
use busbooking;
create table booking(
ID varchar(30),
user_ID varchar(30),
reciver_ID varchar(30),
date varchar(40),
status varchar(40) );
insert into booking(ID,user_ID,reciver_ID,date,status)value(
'N001','bus1','C01','02/07/25','live'),(
'M001','bus2','C02','21/07/25','Alive'),(
'N002','bus3','C04','31/07/25','live'),(
'M002','bus4','C05','14/07/25','live');
select*from booking;
use busbooking;
create table Location(
name varchar(30),
adderss varchar(30),
City varchar(30),
Country varchar(30));
insert into Location(name,adderss,city,country)value(
'Hari','2Street','salem','india'),(
'saran','ramlinga nagar','trichy','india'),(
'nandha','ramanagar','salem','india'),(
'mythish','mallaikings','namakkal','india');
select*from Location;
use busbooking;
create table payment(
payment_ID varchar(30),
booking_details varchar(30),
amount int,
payment_details varchar(30));
insert into payment(payment_ID,booking_details,amount,payment_details)value(
'22@04','c04','350','netbanking'),(
'22@05','c11','240','upi'),(
'22@06','c22','340','cash'),(
'22@07','c23','610','atm card');
select*from payment;
