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

--Using "AND"
select * from student
where studentMarks > 75 and studentMarks <90;

--Using "OR"
select * from student
where studentName = 'Kalyan' or studentName = 'Madhav'

--Using "NOT"
select * from student
where not studentMarks > 70;