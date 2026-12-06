create table student(
	studentID int primary key identity,
	studentName nvarchar(30),
	studentMarks int
);

insert into student values('Kalyan', 75);
insert into student values('Raju', 90);
insert into student values('Lakshmi', 85);
insert into student values('Koti', 83);
insert into student values('Varshini', 80);
insert into student values('Sathwika', 60);
insert into student values('Lavanya', 58);
insert into student values('Banu', 50);

--Minimum function:
select min(studentMarks) from student;

--Maximum function:
select max(studentMarks) from student;

--Average function:
select avg(studentMarks) from student;

--Count function:
select count(studentID) from student;

--Sum function:
select sum(studentMarks) from student;