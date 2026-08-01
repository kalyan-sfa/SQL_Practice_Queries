Create table Employee(
	Emp_ID int identity,
	Emp_Name varchar(20),
	Emp_Dept varchar(20),
	Emp_Salary int
)

insert into Employee values('Shiva', 'CSE', 20000);
insert into Employee values('Hari', 'Civil', 25000);
insert into Employee values('Bhavani', 'AME', 40000);
insert into Employee values('Ganesh', 'EEE', 30000);
insert into Employee values('Kumar', 'ECE', 45000);

Select * from employee;
