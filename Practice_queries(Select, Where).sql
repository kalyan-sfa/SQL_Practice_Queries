create table Student(
	Stu_ID int,
	Stu_Name varchar(20),
	Stu_Branch varchar(20),
	Stu_City varchar(30),
	Stu_Gender varchar(1)
);

Insert into Student values(19, 'M.Varshini', 'Civil', 'Tenali', 'F');
Insert into Student values(55, 'T.Vijaya Rani', 'CSE-AI', 'Ongole', 'F');
Insert into Student values(23, 'D.Kalyan', 'CSE-AI', 'Narasaraopet', 'M');
Insert into Student values(08, 'SK.Arif', 'CSE-AI', 'Macharla', 'M');
Insert into Student values(42, 'P.SK.Sardhar', 'CSE-AI', 'Reddi Gudem', 'M');

Select * from Student;

select * from Student
where Stu_Gender = 'M'

select * from Student
where Stu_Branch = 'CSE-AI'

select * from Student
where Stu_ID = 55;