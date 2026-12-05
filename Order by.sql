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

--By default it was in ascending order form
select * from Student
order by S_Marks;

--For descending order
select * from Student
order by S_Marks desc;
