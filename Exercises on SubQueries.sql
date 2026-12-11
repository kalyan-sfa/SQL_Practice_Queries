create table Employee(
	EmpID int primary key identity,
	EmpName nvarchar(10),
	Salary int,
	DeptID int,
	ManagerID int
);


insert into Employee values('Rahul', 50000, 101, NULL);
insert into Employee values('Kiran', 35000, 102, 1);
insert into Employee values('Suresh', 45000, 101, 1);
insert into Employee values('Priya', 60000, 103, 1);
insert into Employee values('Anil', 30000, 102, 2);
insert into Employee values('Divya', 55000, 103, 4);
insert into Employee values('Ravi', 25000, 101, 3);
insert into Employee values('Sneha', 40000, 102, 2);

select * from Employee;

create table Department(
	DeptID int primary key,
	DeptName nvarchar(10)
);

insert into Department values(101, 'IT');
insert into Department values(102, 'HR');
insert into Department values(103, 'Finance');

select * from Department;

---1. Write a query to find employees whose salary is greater than the average salary of all employees.

select * from Employee
where Salary > (
	select avg(Salary)
	from Employee
);

---2. Write a query to find employees who earn the highest salary.
select * from Employee
where Salary = (
	select max(Salary)
	from Employee
);

---3. Write a query to find employees who earn the lowest salary.
select * from Employee
where Salary = (
	select min(Salary)
	from Employee
);

---4. Find employees in the IT department
select * from Department;
Select * from Employee
where DeptID = (
	SELECT DeptID
	FROM Department
	WHERE DeptName = 'IT'
);

---Write a SQL query to find employees whose salary is greater than Rahul's salary.
Select * from Employee
where Salary > (
	Select Salary 
	from Employee
	Where EmpName = 'Rahul'
);

---Write a SQL query to find employees whose salary is less than the average salary of all employees.
select * from Employee
where Salary < (
	select avg(Salary)
	from Employee
);

---Write a SQL query to find all employees who work in the same department as Kiran.
select * from Employee
where DeptID = (
	select DeptId
	from Employee
	Where EmpName = 'Kiran'
);

---Write a SQL query to find employees whose salary is greater than the salary of at least one employee in the HR department.


select * from Employee
WHERE Salary > ANY (
    SELECT Salary
	FROM Employee
	WHERE DeptID = (
		SELECT DeptID
		FROM Department
		WHERE DeptName = 'HR'
	)
);

---9. Write a SQL query to find employees whose salary is greater than every employee's salary in the HR department.
select * from Employee
where Salary > (
	select max(Salary)
	from Employee
	where DeptID = (
		select DeptID 
		from Department
		where DeptName = 'HR'
	)
);

---10. Write a SQL query to find departments that have at least one employee.
select * from Department
where DeptID in (
	select DeptID
	from Employee
);

---11. Write a SQL query to find employees who are not working in the IT department, using a subquery.
select * from Department;
Select * from Employee
where DeptID not in (
	select DeptID
	from Department
	where DeptName = 'IT'
);

---12. Write a SQL query to find the second-highest distinct salary using a subquery.
select Max(Salary) from Employee
where Salary < (
	Select Max(Salary)
	from Employee
);

---13. Write a SQL query to find the third-highest distinct salary using subqueries.
Select Max(Salary) From Employee
where Salary < (
	Select Max(Salary)
	From Employee
	where Salary < (
		select Max(Salary)
		from Employee
	)
);

---14. Write a SQL query to find employees who earn more than the average salary of their own department.
SELECT *
FROM Employee E1
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employee E2
    WHERE E1.DeptID = E2.DeptID
);

---15. Write a SQL query to find the department that has the highest average employee salary.
SELECT D.DeptName, A.AvgSalary
FROM Department D
JOIN (
    SELECT DeptID, AVG(Salary) AS AvgSalary
    FROM Employee
    GROUP BY DeptID
) AS A
ON D.DeptID = A.DeptID
WHERE A.AvgSalary = (
    SELECT MAX(AvgSalary)
FROM (
    SELECT DeptID, AVG(Salary) AS AvgSalary
    FROM Employee
    GROUP BY DeptID
) AS B
);
