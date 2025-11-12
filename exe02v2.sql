create database gelinhos;

use gelinhos;

create table Sorvete(
Id int(3) zerofill primary key not null auto_increment,
Nome char(25) not null,
Cobertura char(20) not null,
Preco decimal (6,2) not null,
Fabricante char(20) not null
);
insert sorvete values (0, "chocolate", "cobertura simples", 2.50, "Geladao"),
(0, "creme", "cobertura simples", 2.50, "Congela"),
(0, "Limao", "sem cobertura", 2.00, "Frutz"),
(0, "Pitanga", "sem cobertura", 2.00, "Frutz"),
(0, "crocante", "cobertura simples", 2.50, "Geladao"),
(0, "creme holandes", "cobertura simples", 2.50, "Congela"),
(0, "Laranja", "sem cobertura", 2.00, "Frutz"),
(0, "Uva", "sem cobertura", 2.00, "Frutz"),
(0, "Skimo", "cobertura simples", 3.50, "Geladao"),
(0, "Cascao", "cobertura simples", 3.50, "Congela"),
(0, "Abacaxi", "sem cobertura", 2.00, "Frutz"),
(0, "Kiwi", "sem cobertura", 2.00, "Frutz"),
(0, "Moranguete", "cobertura simples", 3.00, "Geladao"),
(0, "Queijo", "cobertura simples", 2.50, "Congela"),
(0, "Uvaia", "sem cobertura", 2.00, "Frutz"),
(0, "Umbu", "sem cobertura", 2.00, "Frutz"),
(0, "Cornetao", "cobertura simples", 3.50, "Congela"),
(0, "Groselha", "sem cobertura", 2.00, "Frutz"),
(0, "Papaya", "sem cobertura", 2.00, "Frutz"),
(0, "Leite Condensado", "cobertura simples", 2.50, "Geladao");

select * from Sorvete;

update Sorvete
set Cobertura = "Simples"
where Cobertura = "cobertura simples";

update Sorvete
set cobertura = "Casquinha", fabricante="Gellato"
where cobertura = "Simples" and fabricante="Geladao";

update Sorvete
set preco = preco * 1.25
where fabricante = "Frutz";
