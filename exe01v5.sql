/*drop database Livraria;*/categoriacategoria
create database Livraria;
use Livraria;

create table categoria (

numero int primary key auto_increment not null,
tipo varchar (20) not null
);

insert categoria values (0, "Livros");
insert categoria values (0, "Dvd");

create table produtos (

id int primary key auto_increment not null,
nome char(25) not null,
preco decimal (6,2) not null,
catNum int(3) not null,
foreign key(catNum) references categoria(numero)
);

insert produtos values (0, "Codigo da Vinci", 39.99, 1);
insert produtos values (0, "Diario de um mago", 19.99, 1);
insert produtos values (0, "Hancock", 89.99, 2);
insert produtos values (0, "Eu sou a lenda", 79.99, 2);

SELECT categoria.tipo, produtos.nome, produtos.preco
FROM produtos INNER JOIN categoria
ON produtos.catNum = categoria.numero;

select * from categoria;

insert categoria values (0, "Escritório"),
						(0, "Doces");
                        
/*A)Pois eles não foram apontados na tabela produtos*/

insert produtos values (0, "Caneta", 3.5, 3);

SELECT produtos.id as "Id do Produto", produtos.nome as "Nome do Produto", produtos.preco as "Preço do Produto", categoria.tipo as "Tipo de Produto"
FROM produtos INNER JOIN categoria
ON produtos.catNum = categoria.numero;

SELECT Categoria.*, Produtos.*
FROM Categoria LEFT JOIN Produtos
ON Categoria.Numero = Produtos.CatNum;

SELECT Categoria.*, Produtos.*
FROM Categoria RIGHT JOIN Produtos
ON Categoria.Numero = Produtos.CatNum;
/*Right Join e left join são a mesma coisa*/