--Table 1
create table Actor(
	ActID int primary key identity(100, 5),
	ActorName nvarchar(50),
	Industry nvarchar(30)
);

insert into Actor values('Nani', 'TFI');
insert into Actor values('Prabhas', 'TFI');
insert into Actor values('Hritik Roshan', 'BFI');
insert into Actor values('Rajinikanth', 'KFI');
insert into Actor values('Shah Rukh Khan', 'BFI');

select * from Actor;

--Table 2
create table lang(
	ActID int,
	Actor_lang nvarchar(50),
);

insert into lang values(105, 'Telugu');
insert into lang values(110, 'Hindi');
insert into lang values(100, 'Telugu');
insert into lang values(115, 'Tamil');

select * from lang;

select * from Actor
Inner join lang
on Actor.ActID = lang.ActID; --This query gives the output with two ActID columns. Because it is existing in both table. 

--Two get output with all columns without repeating any column, the query is as follow:
select Actor.ActID, Actor.ActorName, Actor.Industry, lang.Actor_lang from Actor
Inner join lang
on Actor.ActID = lang.ActID;
