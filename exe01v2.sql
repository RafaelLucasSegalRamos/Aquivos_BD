create database empresa;

use empresa;

create table seguranca(
	matricula varchar(23) not null,
    nome varchar(30) not null,
    cargo varchar(30) not null,
    salario double not null,
    primary key(matricula)
);

create table material(
	numero int not null auto_increment,
    tipo varchar(30) not null,
    marca varchar(30) not null,
    primary key(numero)
);

create table cliente(
	cnpj int not null,
    nome varchar(30) not null,
    endereco varchar(60) not null,
    primary key(cnpj)
);

create table escala(
	id int not null auto_increment,
    data date not null,
    seuranca_Matricula int not null,
    material_Numero int not null,
    cliente_CNPJ varchar(23) not null,
    primary key(id),
    foreign key(seuranca_Matricula) references seguranca(matricula),
    foreign key(material_Numero) references materiais(numero),
    foreign key(cliente_CNPJ) references cliente(cnpj)
);

show tables;

desc seguranca;
desc material;
desc cliente;
desc escala;

alter table cliente add email varchar(50) not null;
alter table seguranca change cargo funcao varchar(30) not null;
alter table cliente drop column email;
alter table material rename materiais;

desc materiais;

insert seguranca values (default, "Jonny Ramone", "segurança", 2500.00),
						(default, "Serji Tankian", "segurança",	2000),
                        (default, "Corey Taylor", "segurança", 973.00);
                        
insert materiais values (default, "Lanterna", "Shing Ling"),
                        (default, "Cassetete", "Arrebenta");
					
insert cliente values 	("00.123.445.685/0001-22", "89fm", "Av. Paulista"),
						("11.987.654.321/0001-33", "Supermercado Extra", "Av. Interlagos"),
                        ("11.999.888.777/0001-66", "Supermercado Extra", "Av. Cupêce");
                        
                        
insert escala values (default, "2018-08-08", 1 , 2, "00.123.445.685/0001-22"),
                     (default, "2018-08-09", 2 , 1, "11.987.654.321/0001-33");
                     
select * from seguranca;
select * from materiais;
select * from cliente;
select * from escala; 
					