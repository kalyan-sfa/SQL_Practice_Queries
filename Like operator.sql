---LIKE OPERATOR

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

---Query for retriving the record based on our requirements:
---Retriving records like starting with particular letter
select * from student
where studentName like 'K%';

---Retriving records that ends with particular letter
select * from student
where studentName like '%s';

---Retriving records that are having particular number of characters
select * from student
where studentName like '____'; ---4 Underscore is == 4 letters

---Retriving records that are having particular number of letters after the letter we have provided
select * from student
where studentName like 'P______';

---Retriving records that are having particular number of letters before the letter we have provided
select * from student
where studentName like '___________n';

---Retriving record that existing a particular letter/number in it
select * from student;
select * from student 
where studentName like '%P%';