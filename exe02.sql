create database Cadastro;
use Cadastro;
create table funcionario(
	ID_func int not null auto_increment unique,
    nome varchar(30),
    funcao varchar(30),
    salario decimal(10,2),
    primary key(ID_func)
) default charset = utf8;

show tables;

desc funcionario;

select * from funcionario;