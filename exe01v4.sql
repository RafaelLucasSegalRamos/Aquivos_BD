create database contatos;

use contatos;

CREATE table meus_contatos (
id int(3) not null primary key auto_increment,
nome char(25),
celular varchar(14),
cidade varchar(20)
);
INSERT Meus_Contatos VALUES (0, "Joey", 123456789, "Limeira");
INSERT Meus_Contatos VALUES (0, "Marc", 123499999, "Araras");
INSERT Meus_Contatos VALUES (0, "AAAA", 222256789, "São Paulo");
INSERT Meus_Contatos VALUES (0, "BBBB", 133449999, "Campinas");
INSERT Meus_Contatos VALUES (0, "CCcc", 123488809, "Limeira");
INSERT Meus_Contatos VALUES (0, "Dddd", 120009999, "Araras");
INSERT Meus_Contatos VALUES (0, "Eeee", 222250000, "São Paulo");
INSERT Meus_Contatos VALUES (0, "Ffff", 133449749, "Campinas");
INSERT Meus_Contatos VALUES (0, "Gggg", 100456789, "Limeira");
INSERT Meus_Contatos VALUES (0, "Hhhh", 997899999, "Araras");
INSERT Meus_Contatos VALUES (0, "iiii", 985646789, "São Paulo");
INSERT Meus_Contatos VALUES (0, "jjjj", 133449999, "Campinas");
INSERT Meus_Contatos VALUES (0, "Llll", 887529662, "Jundiai");
INSERT Meus_Contatos VALUES (0, "Mmmm", 102458799, "ABC");
INSERT Meus_Contatos VALUES (0, "Nnnn", 222250000, "Guarulhos");
INSERT Meus_Contatos VALUES (0, "Oooo", 133449749, "Santos");
INSERT Meus_Contatos VALUES (0, "Pppp", 985646789, "São Paulo");
INSERT Meus_Contatos VALUES (0, "Qqqq", 887549999, "Campinas");
INSERT Meus_Contatos VALUES (0, "Rrrr", 899999662, "Jundiai");
INSERT Meus_Contatos VALUES (0, "Ssss", 457458799, "ABC");
INSERT Meus_Contatos VALUES (0, "Tttt", 245780005, "Guarulhos");
INSERT Meus_Contatos VALUES (0, "Uuuu", 993449784, "Santos");
INSERT Meus_Contatos VALUES (0, "Vvvv", 875458799, "São Vicente");
INSERT Meus_Contatos VALUES (0, "Xxxx", 222250000, "Cordeiropolis");
INSERT Meus_Contatos VALUES (0, "Zzzz", 133449749, "Sorocaba");
INSERT Meus_Contatos VALUES (0, "Janny", 123456789, "Limeira");
INSERT Meus_Contatos VALUES (0, "Mirian", 123499999, "Araras");
INSERT Meus_Contatos VALUES (0, "Anta", 222256789, "São Paulo");
INSERT Meus_Contatos VALUES (0, "Bella", 133449999, "Campinas");
INSERT Meus_Contatos VALUES (0, "Camila", 123488809, "Limeira");
INSERT Meus_Contatos VALUES (0, "Daniel", 120009999, "Araras");
INSERT Meus_Contatos VALUES (0, "Eelipe", 222250000, "São Paulo");
INSERT Meus_Contatos VALUES (0, "Fabio", 133449749, "Campinas");
INSERT Meus_Contatos VALUES (0, "Gabriela", 100456789, "Limeira");
INSERT Meus_Contatos VALUES (0, "Hugo", 997899999, "Araras");
INSERT Meus_Contatos VALUES (0, "Ingrid", 985646789, "São Paulo");
INSERT Meus_Contatos VALUES (0, "Junior", 133449999, "Campinas");
INSERT Meus_Contatos VALUES (0, "Laura", 888999662, "Jundiai");
INSERT Meus_Contatos VALUES (0, "Manuel", 102458799, "ABC");
INSERT Meus_Contatos VALUES (0, "Nanda", 222250000, "Guarulhos");
INSERT Meus_Contatos VALUES (0, "Oscar", 133449749, "Santos");
INSERT Meus_Contatos VALUES (0, "Paula", 985646789, "São Paulo");
INSERT Meus_Contatos VALUES (0, "Robson", 887549999, "Campinas");
INSERT Meus_Contatos VALUES (0, "Rafael", 899999662, "Jundiai");
INSERT Meus_Contatos VALUES (0, "Sergio", 457458799, "ABC");
INSERT Meus_Contatos VALUES (0, "Taty", 245780005, "Guarulhos");
INSERT Meus_Contatos VALUES (0, "Yasmin", 993449784, "Santos");
INSERT Meus_Contatos VALUES (0, "Victor", 875458799, "São Vicente");
INSERT Meus_Contatos VALUES (0, "Ramom", 222250000, "Cordeiropolis");
INSERT Meus_Contatos VALUES (0, "Zyon", 133449749, "Sorocaba");
INSERT Meus_Contatos VALUES (0, "Gabriela", 999885510, "Limeira");

select id, cidade from Meus_Contatos where celular="102458799";

select id from Meus_Contatos where nome="Gabriela";

select nome, celular from Meus_Contatos where cidade="São Paulo";

select nome, celular from Meus_Contatos where cidade="São Paulo" and celular like ("9%");

select * from Meus_Contatos where celular like ("8%");

select distinct nome as nome_completo from Meus_Contatos;

select * from Meus_Contatos order by cidade;

create table produto (

num int primary key auto_increment,
nome varchar(30) not null,
valor decimal (6, 2) not null

);

insert produto values (0, "PS1", 250.00),
(0, "PS2", 500.00),
(0, "PS3", 1000.00),
(0, "PS4", 1500.00),
(0, "PS1", 3500.00),
(0, "xbox 360", 500.00),
(0, "xbox 720", 1000.00),
(0, "xbox 1140", 2000.00),
(0, "nintendinho", 300.00),
(0, "Super Nintendo", 600.00),
(0, "Hiper Nintendo", 1200.00),
(0, "Ultra Nintendo", 2400.00);

