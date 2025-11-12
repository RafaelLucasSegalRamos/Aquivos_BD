create schema empresa02;
use empresa02;

create table material(
	numero int primary key auto_increment not null,
    marca varchar(50) not null,
    tipo varchar(50) not null
);

create table cliente(
	cnpj varchar(20) primary key not null,
    nome varchar(50) not null,
    endereco varchar(80) not null
);

DROP TABLE cliente;

create table funcionario(
	matricula int primary key auto_increment not null,
    nome varchar(50) not null,
    cargo varchar(50) not null,
    numero_material int not null,
    cnpj_cliente varchar(20),
    constraint FK_numMat foreign key (numero_material) references material(numero),
    constraint FK_cnpjCliente foreign key (cnpj_cliente) references cliente(cnpj)
);
desc cliente;
desc material;
desc funcionario;

insert into cliente values ("00.000.000/0001-00", "Rafael Lucas", "Não te importa :)");
insert into material values (default, "Ypê", "Produto de limpeza");
insert into materiais values( default, "Anel do Lanterna Verde", "Xing Ling");
insert into funcionario values (default, "Jorge", "Faxineiro", 1, "00.000.000/0001-00");

alter table funcionario change cargo funcao varchar(50) not null;
alter table material rename materiais;


select * from cliente;
select * from materiais;
select * from funcionario; 