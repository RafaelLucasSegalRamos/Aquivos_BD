create database Empresa;
use Empresa;

create table agencia(	
	codigo int auto_increment not null,
    nome varchar(50) not null,
    cidade varchar(50),
    primary key(codigo)
);

create table cliente(	
	id int auto_increment not null,
    nome varchar(50) not null,
    rua varchar(50),
    cidade varchar(50),
    primary key(id)
);

create table depositos(	
	numero int auto_increment not null,
    valor decimal(10,2) not null,
    dataDMA date not null,
    primary key(numero)
);

create table emprestimos(	
	cod int auto_increment not null,
    valor decimal(10,2) not null,
    parcelas int not null,
    dataDMA date not null,
    primary key(cod)
);

show tables;