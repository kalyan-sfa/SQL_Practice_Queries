create table stateInfo(
	stateID int primary key identity,
	statename nvarchar(50),
	statecode nvarchar(20),
);

insert into stateInfo values('Andhra Pradesh', 'AP');
insert into stateInfo values('Telangana', 'TG');
insert into stateInfo values('Madhya Pradesh', 'MP');
insert into stateInfo values('Maharastra', 'MH');
insert into stateInfo values('Karnataka', 'KA');

select * from stateInfo;

--Connecting the tables based on the common columns
--Method 1
---create table distictInfo(
---	distictID int primary key,
---	distictname nvarchar(50),
---	stateID int references stateInfo(stateID)
---);

--Connecting the table based on the common clumn using Foreign key
--Method 2
create table distictInfo(
	distictID int primary key,
	distictname nvarchar(50),
	stateID int,
	CONSTRAINT FK_StateID FOREIGN KEY (stateID)
		REFERENCES stateInfo(stateID)
);

select * from distictInfo;

insert into distictInfo values(1, 'Mumbai', 4);
insert into distictInfo values(2, 'Pune', 4);

insert into distictInfo values(3, 'Bidar', 5);
insert into distictInfo values(4, 'Chikballapur', 5);

--If the progammer wants to remove the FK CONSTRAINT, the query is as follow:
Alter table distictInfo
drop FK_StateID;