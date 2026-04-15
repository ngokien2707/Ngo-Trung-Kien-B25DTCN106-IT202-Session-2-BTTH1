create database person_hobby_manage;
use person_hobby_manage;

create table persons (
    personid int not null primary key,
    lastname varchar(255) not null,
    firstname varchar(255) not null,
    email varchar(100) not null unique,
    address varchar(255),
    city varchar(255)
);

create table hobbies (
    id int not null primary key,
    name varchar(100) not null check (char_length(name) > 4),
    personid int not null,
    foreign key (personid) references persons(personid)
);
