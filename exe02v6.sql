-- drop database Lanchonete;
create database Lanchonete;
use Lanchonete;
create table Marca (

Id int(3) primary key auto_increment,
Nome char (20) not null
);

INSERT Marca VALUES (0, "Nestle"),
(0, "Ambev"),
(0, "Caseiro")
;

create table Produto (

Codigo int(8) primary key auto_increment,
Nome varchar (30) not null,
Validade Date not null,
MarcaId int(3) not null,
foreign key (MarcaId) references Marca (Id)
);

INSERT Produto VALUES (0, "Chocolate Prestigio", "2018/12/15", 1),

(0, "Pacote Bolacha", "2018/12/30", 1),
(0, "Nescau Prontinho", "2019/01/01", 1),
(0, "Guarana Antartica", "2022/05/05", 2),
(0, "Pepsi", "2022/05/05", 2),
(0, "Coxinha", current_date + 10, 3),
(0, "Lanche Natural", current_date, 3),
(0, "Trufa", current_date + 7, 3)
;

create table Financeiro (

Numero int(8) primary key auto_increment,
Vl_Compra decimal (5,2) not null,
Qtd int(8) not null,
ProdCod int(3) not null,
foreign key (ProdCod) references Produto(Codigo)
);

INSERT Financeiro VALUES (0, 1.60, 30, 1),
(0, 1.99, 10, 2),
(0, 1.50, 50, 3),
(0, 2.00, 30, 4),
(0, 2.00, 30, 5),
(0, 2.00, 15, 6),
(0, 3.50, 15, 7),
(0, 3.00,15, 8)
;

create table cliente (
	Id int(8) primary key auto_increment,
    Nome varchar (30) not null,
    Telefone int(9) not null
);

insert cliente values (0, "Donattelo", 987654321),
					  (0, "Raphael", 963852741),
                      (0, "Michelangello", 951753852),
                      (0, "Leonardo", 998877665),
                      (0, "Splinter", 878965412);
                      
select * from cliente;
                      
create table Venda (
	Num int(8) primary key auto_increment,
    cliente_id int(8) not null,
    prod_cod int(3) not null,
    dataa date,
    valor_venda int(10),
    foreign key (cliente_id) references cliente(Id),
    foreign key (prod_cod) references Produto(Codigo)
);

insert Venda values (1, 1, 8, "2018-09-11", 4),
					(2, 2, 2, "2018-09-11", 3),
                    (3, 3, 4, "2018-09-11", 4),
                    (4, 4, 4, "2018-09-11", 4);

/*Selecione o nome, e o telefone do cliente que nunca
efetuou uma compra.Selecione o nome, e o telefone do cliente que nunca
efetuou uma compra.*/

select cliente.nome, cliente.telefone from cliente where cliente.Id not in (select venda.cliente_id from Venda);


select * from Marca where Nome != "Nestle";