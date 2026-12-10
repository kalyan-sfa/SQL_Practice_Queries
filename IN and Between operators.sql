create table employee(
	ID int primary key identity,
	Name nvarchar(50),
	Role nvarchar(20),
	Experience int,
	Salary int
);

insert into employee values('Achuta', 'Senior AI Engineer', 21, 150000);
insert into employee values('Balaji', 'Prompt Engineer', 10, 80000);
insert into employee values('Chanakya', 'Cyber Security', 7, 50000);
insert into employee values('Durga', 'Web Developer', 18, 90000);
insert into employee values('Gagan', 'AI Developer', 5, 40000);
insert into employee values('Hari', 'Snowflake Architecture', 9, 65000);
insert into employee values('Shiva', 'Graphic Designer', 12, 20000);


---Retriving the records with only the salaries with 80k, 50k, and 20k 
select * from employee
where salary in (80000, 20000, 50000);

---Retriving the records in which the experience exist in between 10 and 25
select * from employee
where Experience between 10 and 25;