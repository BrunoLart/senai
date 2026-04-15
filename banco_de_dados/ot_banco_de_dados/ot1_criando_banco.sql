-- criando o banco de dados mercado
create database mercado;

use mercado;

-- tabela para guardar as categorias dos produtos
create table categoria (
    idcategoria int not null primary key auto_increment,
    descricao varchar(45)
);

-- inserindo as categorias
insert into categoria values (1, 'Higiene pessoal');
insert into categoria values (2, 'Limpeza');
insert into categoria values (3, 'Cama, mesa e banho');
insert into categoria values (4, 'Frios');
insert into categoria values (5, 'Bazar');

-- buscando todos os dados
select * from categoria;

-- atualizando um registro
update categoria set descricao = 'Frios e laticinios' where idcategoria = 4;

-- deletando um registro
delete from categoria where idcategoria = 5;

-- verificando depois das alteracoes
select * from categoria;
