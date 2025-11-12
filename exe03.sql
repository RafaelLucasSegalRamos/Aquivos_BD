create database escola;
use escola;

create table aluno(
	ID_Aluno int auto_increment not null,
    nome varchar(50) not null,
    idade int,
    primary key(ID_Aluno)
);

show tables;
desc aluno;

drop schema escola;