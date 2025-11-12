create database biblioteca;
use biblioteca;

create table aluno(
ra int primary key,
nome varchar(50) not null,
telefone int(9) not null
);
insert aluno values (12345, "Joey Ramone", 991213344),
(54321, "Lars Ulrich", 977889966),
(11223, "Serj Tankian", 987658899),
(98765, "Vicky Psarakis", 922556688),
(56789, "Corey Taylor", 901238525);

create table funcionario(
matricula int(5) primary key auto_increment,
nome varchar(50) not null,
cargo varchar(30) not null
);
insert funcionario values (0, "Melvil Dewey", "Bibliotecario 1"),
(0, "Manuel Bastos Tigre", "Bibliotecario 2");

create table livro(
isbn int(5) primary key not null,
nome varchar(50) not null,
secao varchar(20) not null
);
insert livro values (11111, "Vida Punk", "musica"),
(22222, "Mestres da Bateria", "musica"),
(33333, "Sexta-feira 13", "terror"),
(44444, "Mulheres do Rock", "musica"),
(55555, "O exorcista", "terror"),
(66666, "O chamado", "terror"),
(77777, "Mascaras", "musica"),
(88888, "ToxiCity", "musica"),
(99999, "Diario de um Mago", "esoterismo");

create table Emprestimo(
numero int(3) primary key auto_increment,
retirada date not null,
devolucao date not null,
aluno_ra int(5) not null,
foreign key(aluno_ra) references Aluno (ra),
funcionario_matricula int(5) not null,
foreign key(funcionario_matricula) references Funcionario (matricula),
livro_isbn int(5) not null,
foreign key(livro_isbn) references Livro (isbn)
);
insert emprestimo values (0, "2018/01/02", "2018/01/17", 12345, 1, 11111),
(0, "2018/01/15", "2018/02/01", 11223, 2, 88888),
(0, "2018/04/05", "2018/04/20", 56789, 2, 77777),
(0, "2018/03/15", "2018/03/30", 98765, 1, 44444),
(0, "2018/06/06", "2018/06/21", 56789, 1, 55555),
(0, "2018/08/01", "2018/08/16", 12345, 2, 22222),
(0, "2018/10/10", "2018/10/25", 11223, 1, 66666);

create table Restricao(
Id int(2) primary key auto_increment,
aluno_RA int(5) not null,
livro_isbn int(5) not null,
foreign key(aluno_RA) references Aluno (RA),
foreign key(livro_isbn) references Livro (isbn)
);
insert restricao values(0, 12345, 22222);