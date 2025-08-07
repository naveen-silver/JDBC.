create database Company;
use Company;
create table Employee(
employee_id int unique,
first_name varchar(30),
last_name varchar(10),
salary int,
joining_date varchar(30),
department varchar(50),
primary key(employee_id));
insert into Employee(employee_id,first_name,last_name,salary,joining_date,department) value(
1,'Venkatesh', 'S', 100000, '2015/8/28', 'banking'),(
2, 'Ragavi', 'P', 75000, '2015/08/28', 'business'),(
3, 'Gopinath', 'C', 50000, '2016/03/02', 'pharma'),(
4, 'Dinesh', 'G', 50000, '2016/03/02', 'insurance'),(
5, 'Saibabu', 'E', 40000, '2017\07/08', 'software'),(
6, 'Hasan', 'S', 29000, '2017/07/08', 'manufacturing'),(
7, 'Divya', 'P', 33000, '2017/07/08', 'healthcare'),(
8, 'Aravindan', 'R', 40000, '2017/07/08', 'healthcare'),(
9, 'Sathish', 'MD', 45000, '2016/03/2', 'automobile'),(
10, 'Prasanth', 'PKP', 34000, '2016/03/02', 'insurance'),(
11, 'Vijay', 'R', 25684, '2016/03/02', 'business'),(
12, 'Sivakumar', 'K', 54789, '2016/03/02', 'software');
select*from Employee;
use Company;
create table Incentive(
Employee_ref_ID int, Incentive_date varchar(50),incentive_amount int,foreign key(Employee_ref_ID) references Employee(employee_id));
insert into Incentive(Employee_ref_ID,Incentive_date,incentive_amount)value(
1,"01-FEB-16",5000),(
2,"01-FEB-16",3000),(
3,"01-FEB-17",4000),(
1,"01-JAN-17",4500),(
2,"01-JAN-17",3500);
-- get all employee details from employee table
select*from Employee;
-- get first_name,last_name from employee table
select first_name,last_name from Employee;
-- get first name alias in Employee name
select first_name as EmployeeName
from Employee;
-- get first name from employee table in uppercase
select upper(first_name)
from Employee ;
-- get first name from employee table in lowercase
select lower(first_name)
from Employee;
-- get unique department from employee table 
select distinct department 
from Employee ;
-- get first 3 of first name form employee table
select substr(first_name,1,3)
from Employee;
-- get 'a' in ragavi from employee table
select position("a"in first_name )from Employee where employee_id = 2;
-- get first name from employee table after while removing rigth space
select rtrim(first_name)
from Employee;
-- get first name from employee table after while removing left space
select ltrim(first_name)
from Employee;
-- get length of first name form employee table
select length(first_name)
from Employee;
-- get replace "a" to "$" of first name form employee table
select Replace(first_name,"a","$")
from Employee;
-- get first name and last_name form employee table saparate by a"_"
select concat(first_name,"_",last_name) 
from Employee;
-- get first name ,joining date ,month,year form employee table
select concat(first_name," ",joining_date)
from Employee;
-- get all employee details from employee table using first name order by ascending
select*from Employee
order by first_name;
-- get all employee details from employee table using first name order by descending
select*from Employee
order by first_name desc;
-- get all employee details from employee table order by first name ascending and descending
select*from Employee
order by first_name asc,salary desc;
-- get all employee details from employee table whose name by "Dinesh"
select*from Employee
where first_name like "dinesh" ;
-- get all employee details from employee table whose name by "ragavi"
select*from Employee
where first_name like "ragavi" ;
-- get all employee details from employee table whose name by "ragavi" and "dinesh"
select*from Employee
where first_name in ("dinesh","ragavi");
-- get all employee details from employee table whose name by not in "dinesh"and"ragavi"
select*from Employee
where first_name not in ("dinesh","ragavi");
-- Get employee details from employee table whose first name starts with 's'
select*from Employee
where first_name like "s%";
-- Get employee details from employee table whose first name contains 'u'
select*from Employee
where first_name like "%u%";
-- Get employee details from employee table whose first name ends with 'n' and name contains 4 letters

-- Get employee details from employee table whose first name starts with 'T' and name contains 4 letters
-- Get employee details from employee table who' s Salary greater than 60000
-- Get employee details from employee table who' s Salary less than 80000
-- Get employee details from employee table who' s Salary between 50000 and 80000
-- Get employee details from employee table whose name is venkatesh and ragavi