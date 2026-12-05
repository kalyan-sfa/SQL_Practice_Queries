create table Student(
	Stu_ID int,
	Stu_Name varchar(20),
	Stu_Branch varchar(20),
	Stu_City varchar(30),
	Stu_Gender varchar(1)
);

Insert into Student values(19, 'Varshini', 'Civil', 'Tenali', 'F');
Insert into Student values(02, 'Prabhas', 'CSE-AI', 'Ongole', 'M');
Insert into Student values(23, 'Kalyan', 'CSE-AI', 'Narasaraopet', 'M');
Insert into Student values(08, 'Arif', 'CSE-AI', 'Macharla', 'M');
Insert into Student values(42, 'Sardhar', 'CSE-AI', 'Reddi Gudem', 'M');

Select * from Student;

select * from Student
where Stu_Gender = 'M'

select * from Student
where Stu_Branch = 'CSE-AI'

select * from Student
where Stu_ID = 55;
