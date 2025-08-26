create database Locadora_DB;

use Locadora_DB;

--comando para verificar informações do BD
exec sp_helpdb Locadora_DB;

create table Cliente (
IDCliente int primary Key,
Nome varchar(100) not null,
Email varchar(100),
Telefone varchar(20),
DataNascimento date
);

select * from  Cliente;

create table Categoria (
IDCategoria int primary key,
NomeCategoria varchar(50) not null
);

select * from Categoria

create table Filmes (
IDFilme int primary key,
Titulo varchar(100) not null,
AnoLançamento int,
IDCategoria int,
foreign Key (IDCategoria) references Categoria(IDCategoria)
);

select * from Filmes

create table Locacao (
IDLocacao int primary key,
IDCliente int,
IDFilmes int,
DataLocacao date,
DataDevolucao date,
foreign key (IDCliente) references Cliente(IDCliente),
Foreign key (IDFilmes) references Filmes(IDFilme)
);

select * from Locacao


select * from Cliente;

--comando para adicionar uma nova coluna BD
alter table Cliente
add CPF varchar(11);

--comando para inserir dados em uma tabela
insert into Cliente Values
(1, 'João Silva', 'joao@email.com', '(14)99999-00001', '1990-01-15', '31931831716'),
(2, 'Maria Souza', 'maria@email.com', '(14)98888-1111', '1985-05-22', '12345678911');

INSERT INTO Cliente (IDCliente, Nome, Email, Telefone, DataNascimento, CPF) VALUES
(3, 'Ana Silva', 'ana.silva@email.com', '(11) 98877-1234', '1990-05-12', '12345678901'),
(4, 'Bruno Costa', 'bruno.costa@email.com', '(21) 99765-4321', '1985-03-22', '23456789012'),
(5, 'Carla Souza', 'carla.souza@email.com', '(31) 98811-2233', '1992-11-08', '34567890123'),
(6, 'Diego Pereira', 'diego.pereira@email.com', '(41) 99988-1122', '1988-07-19', '45678901234'),
(7, 'Eduarda Lima', 'eduarda.lima@email.com', '(51) 99123-4455', '1995-09-30', '56789012345'),
(8, 'Felipe Almeida', 'felipe.almeida@email.com', '(61) 99321-5566', '1983-12-05', '67890123456'),
(9, 'Gabriela Rocha', 'gabriela.rocha@email.com', '(71) 98765-7788', '1998-01-17', '78901234567'),
(10, 'Henrique Santos', 'henrique.santos@email.com', '(81) 99654-8899', '1991-04-25', '89012345678'),
(11, 'Isabela Martins', 'isabela.martins@email.com', '(91) 99543-6677', '1986-10-02', '90123456789'),
(12, 'João Oliveira', 'joao.oliveira@email.com', '(11) 98456-3322', '1993-02-14', '11223344556'),
(13, 'Karen Ribeiro', 'karen.ribeiro@email.com', '(21) 98322-9988', '1989-06-09', '22334455667'),
(14, 'Lucas Fernandes', 'lucas.fernandes@email.com', '(31) 98111-3344', '1994-08-21', '33445566778'),
(15, 'Mariana Dias', 'mariana.dias@email.com', '(41) 98665-4455', '1997-03-11', '44556677889'),
(16, 'Nicolas Teixeira', 'nicolas.teixeira@email.com', '(51) 98234-5566', '1987-12-29', '55667788990'),
(17, 'Olivia Castro', 'olivia.castro@email.com', '(61) 98123-6677', '1999-09-07', '66778899001'),
(18, 'Paulo Mendes', 'paulo.mendes@email.com', '(71) 98987-7788', '1984-05-03', '77889900112'),
(19, 'Renata Gomes', 'renata.gomes@email.com', '(81) 98876-8899', '1996-07-15', '88990011223'),
(20, 'Thiago Araujo', 'thiago.araujo@email.com', '(91) 99754-9900', '1990-11-28', '99001122334');

insert into Categoria values
(1, 'Ação'),
(2, 'Comédia'),
(3, 'Drama');

insert into Categoria values
(4, 'Romance'),
(5, 'Suspense'),
(6, 'Terror'),
(7, 'DFicção científica'),
(8, 'Fantasia'),
(9, 'Aventura'),
(10, 'Animação'),
(11, 'Musical'),
(12, 'Documentário'),
(13, 'Guerra'),
(14, 'Mistério'),
(15, 'Policial');

insert into Filmes values
(1, 'Missão Impossível', 2018, 1), 
(2, 'Se Beber, Não Case', 2009, 2), 
(3, 'À Espera De Um Milagre', 1999, 3);

insert into Filmes values
(4, 'Velocidade Maxima', 2006, 1);

INSERT INTO Filmes (IDFilme, Titulo, AnoLançamento, IDCategoria) VALUES
(5, 'O Resgate Impossível', 2020, 1),   
(6, 'Risos em Família', 2018, 2),       
(7, 'Além das Estrelas', 2021, 7),      
(8, 'A Lenda do Dragão', 2019, 8),      
(9, 'Noites de Terror', 2017, 6),       
(10, 'Corações em Chamas', 2016, 4),    
(11, 'Mistério na Floresta', 2022, 14),  
(12, 'O Último Soldado', 2015, 13),      
(13, 'Viagem Sem Volta', 2019, 9),       
(14, 'A Vida de Einstein', 2014, 12),   
(15, 'Cidade Sob Pressão', 2020, 15),   
(16, 'O Grande Espetáculo', 2018, 11),  
(17, 'Sombras do Passado', 2021, 5),    
(18, 'O Reino Perdido', 2017, 8),       
(19, 'Operação Relâmpago', 2016, 1),    
(20, 'Rindo à Toa', 2022, 2);  

select * from Locacao;

insert into Locacao values 
(1,1,1, '2025-06-01', '2025-06-05'),
(2,2,2, '2025-06-02', '2025-06-07');

INSERT INTO Locacao VALUES
(3,3,5,  '2025-06-03', '2025-06-06'),
(4,4,3,  '2025-06-04', '2025-06-10'),
(5,5,7,  '2025-06-05', '2025-06-09'),
(6,6,8,  '2025-06-06', '2025-06-12'),
(7,7,4,  '2025-06-07', '2025-06-11'),
(8,8,10, '2025-06-08', '2025-06-13'),
(9,9,6,  '2025-06-09', '2025-06-14'),
(10,10,9, '2025-06-10', '2025-06-15'),
(11,11,11,'2025-06-11', '2025-06-16'),
(12,12,12,'2025-06-12', '2025-06-17'),
(13,13,13,'2025-06-13', '2025-06-18'),
(14,14,14,'2025-06-14', '2025-06-19'),
(15,15,15,'2025-06-15', '2025-06-20'),
(16,16,16,'2025-06-16', '2025-06-21'),
(17,17,2, '2025-06-17', '2025-06-22'),
(18,18,1, '2025-06-18', '2025-06-23');

alter table Filmes
add PrecoFilmes decimal(10,2);

update Filmes
set PrecoFilmes = 67.90
where IDFilme = 20;

select * from Filmes;

--comando para atualizar dados
update Cliente
set Telefone = '(14)97777-3333'
where IDCliente = 1;

--consultas com SELECT 
select * from Categoria;

select AnoLançamento, Titulo
from filmes;

select Titulo
from Filmes;

select AnoLançamento
from Filmes;

select IDCategoria
from Filmes;

--comando para eliminar valores duplicados
select Distinct IDCategoria
from filmes;

--comando para criar uma tabela com dados de outra
select Nome, Email
into ClienteSenaiBrotas
from Cliente;
where IDCliente =1;

select * from ClienteSenaiBrotas;


--comando para mudar o nome na tabela
exec sp_rename 'NomeTabela.NomeColunsAntiga', 'NomeColunaNova', 'COLUMN';

-- consulta para retornar valores em um intervalo de tempo
select * from Filmes
where AnoLançamento between 2006 and 2015;

--comando usado para ordenar os resultados de uma cunsulta com base em uma ou mais colnas.
select Titulo,PrecoFilmes
from Filmes 
order by PrecoFilmes desc;

select Titulo,PrecoFilmes
from Filmes 
order by PrecoFilmes asc;

--comando que busca por padrões em texto (com % como coringa)
select * from Filmes
where Titulo like 'o%'; 

--comando que filtra registros que correspondam a uma lista de valores.
select * from Filmes
where AnoLançamento in ('2016', '2020');


--comandos para saber o quanto uma quantia após um ano
select Titulo, AnoLançamento
from Filmes
where AnoLançamento > 2019;


select Nome, DataNascimento
from Cliente
where DataNascimento > '1990-01-01';

--exemplos com FLOAT
select IDFilme, PrecoFilmes
from Filmes
where PrecoFilmes < 15.00;

select Nome, DataNascimento
from Cliente
where DataNascimento < '1996-01-01';

--exemplos com Decimal
select IDFilme, PrecoFIlmes
from Filmes
where PrecoFilmes > 30.00;

select IDFilme, PrecoFilmes
from Filmes
where PrecoFilmes between 15.50 and 26.78;

--Filtros com campos data
select * from Cliente
where DataNascimento <= '1996-01-01';

--comando para retornar a data e a hora da maquina
select DATEADD(dd,20,getdate());

--comando para retornar o comprimento de um nome
select Nome, len(Nome) 'Comprimento do Nome'
from CLiente;


----------------------------Exercícios----------------------

1-
select Titulo, AnoLançamento
from Filmes
where AnoLançamento > '2015';

2-
select * from Cliente
where DataNascimento <= '1990-01-01';

3-
select IDFilme,Titulo, PrecoFIlmes
from Filmes
where PrecoFilmes < 20.00;

4-
select IDFilme, Titulo, PrecoFilmes
from Filmes
where PrecoFilmes between 15.50 and 25.00;

5-
select distinct C.NomeCategoria, F.Titulo, F.AnoLançamento
from Filmes F
inner join Categoria C on F.IDCategoria = C.IDCategoria
where F.AnoLançamento < 2015;

6-
SELECT 
    DataLocacao,
    DATEADD(DAY, 7, DataLocacao) AS DataDevolucaoPrevista
FROM Locacao;
