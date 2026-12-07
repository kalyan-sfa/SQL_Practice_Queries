--Full Exclusive Join

create table student(
	studentID int primary key,
	studentName nvarchar(50),
	studentBranch nvarchar(20)
);

insert into student values(23, 'Kalyan', 'CSE-AI');
insert into student values(47, 'Prabhas', 'Civil');
insert into student values(50, 'Pawan Kalyna', 'Cyber Security');
insert into student values(40, 'Nani', 'Mechanical');
insert into student values(27, 'Gopi', 'EEE');

select * from student;

create table Marks(
	studentID int,
	studentMarks int
);

insert into Marks values(47, 99);
insert into Marks values(50, 100);
insert into Marks values(40, 80);
insert into Marks values(46, 50);
insert into Marks values(10, 65);

select * from Marks;

--Query for Full Exclusive Join
select student.studentID, student.studentName, student.studentBranch, Marks.studentMarks from student
full outer join Marks
on student.studentID = Marks.studentID
where Marks.studentID is NULL;