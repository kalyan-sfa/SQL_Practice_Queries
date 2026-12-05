--Clauses & Statements
create table Student(
	S_ID int,
	S_Name nvarchar(50),
	S_Branch nvarchar(20),
	S_Marks int
);

insert into Student values(101, 'Saraswathi', 'CSE-AIDS', 99);
insert into Student values(102, 'Shiva', 'Automobile', 90);
insert into Student values(103, 'Vishnu', 'ECE', 92);
insert into Student values(104, 'Ganesh', 'Mechanical', 85);
insert into Student values(105, 'Ayyappa', 'Civil', 87);
insert into Student values(106, 'Rama', 'EEE', 77);
insert into Student values(107, 'Hanuma', 'CSE-AI&ML', 87);
insert into Student values(108, 'Kalyan', 'CSE-AI', 75);

--select statement
select * from Student;

--where clause
select * from Student
where S_Marks > 75;

--distinct clause
select distinct S_Branch from Student;

--update statement
Update Student
set S_Name = 'Sri Ram'
where S_Name = 'Rama';

--delete statement
delete from Student
where S_ID = 108;
