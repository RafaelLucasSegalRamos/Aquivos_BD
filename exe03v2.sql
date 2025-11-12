Create database Loja;
Use Loja;
create table produtos(
Cod int(3) zerofill primary key not null auto_increment,
nome char(20) not null,
preco decimal(6,2) not null,
localizacao char(20) default "Gondola"
);
insert produtos values (0, "lanterna", 5.99, "ferramentas"),
(0, "bolacha", 1.99, "alimentos"),
(0, "lixeira", 9.99, "casa"),
(0, "carrinho", 2.99, "brinquedos"),
(0, "cera", 2.99, "automoveis"),
(0, "talheres", 5.99, "casa"),
(0, "Danone", 1.99, "alimentos"),
(0, "Massinha", 1.99, "brinquedos"),
(0, "bolo", 5.99, "alimentos"),
(0, "Jogo de Copo", 39.99, "casa"),
(0, "Boneca Baby", 10.99, "brinquedos"),
(0, "Vela", 15.99, "automoveis"),
(0, "Toalha de mesa", 9.99, "casa"),
(0, "Chiclete", 1.49, "alimentos"),
(0, "Avião Controle", 99.99, "brinquedos")
;

select * from produtos;

update produtos
set preco = 5.99
where nome="lixeira";

update produtos
set preco = preco + 1;

update produtos
set preco = preco * 0.90
where nome = "talheres";

update produtos
set localizacao = "infantil"
where localizacao = "brinquedos";

update produtos
set preco = preco + 0.01
where localizacao = "alimentos" and not nome = "Danone";