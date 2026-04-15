use mercado;

-- criando a tabela de vendas
create table vendas (
    idvenda int not null primary key auto_increment,
    data_venda date
);

-- inserindo as vendas
insert into vendas values (1, '2021-01-23');
insert into vendas values (2, '2021-11-04');
insert into vendas values (3, '2021-07-07');
insert into vendas values (4, '2021-07-08');
insert into vendas values (5, '2021-07-09');
insert into vendas values (6, '2021-07-10');

-- tabela associativa: uma venda pode ter varios produtos
create table vendas_has_produto (
    idvenda int,
    idproduto int,
    quantidade int,
    constraint fkvenda foreign key (idvenda) references vendas (idvenda),
    constraint fkproduto foreign key (idproduto) references produto (idproduto),
    primary key (idvenda, idproduto)
);

-- inserindo os dados da tabela associativa
insert into vendas_has_produto values (1, 1, 5);
insert into vendas_has_produto values (1, 2, 2);
insert into vendas_has_produto values (1, 4, 6);
insert into vendas_has_produto values (2, 1, 2);
insert into vendas_has_produto values (3, 1, 4);
insert into vendas_has_produto values (3, 4, 1);
insert into vendas_has_produto values (4, 1, 3);
insert into vendas_has_produto values (4, 2, 2);
insert into vendas_has_produto values (5, 4, 4);
insert into vendas_has_produto values (6, 2, 1);

-- atividade 1: vendas onde escova dental foi vendida
select vendas.*
from vendas
inner join vendas_has_produto on vendas.idvenda = vendas_has_produto.idvenda
inner join produto on vendas_has_produto.idproduto = produto.idproduto
where produto.descricao = 'Escova dental';

-- atividade 2: datas das vendas de creme dental
select vendas.data_venda
from vendas
inner join vendas_has_produto on vendas.idvenda = vendas_has_produto.idvenda
inner join produto on vendas_has_produto.idproduto = produto.idproduto
where produto.descricao = 'Creme dental';

-- atividade 3: produtos da venda do dia 23/01
select produto.descricao, vendas.data_venda
from produto
inner join vendas_has_produto on produto.idproduto = vendas_has_produto.idproduto
inner join vendas on vendas_has_produto.idvenda = vendas.idvenda
where vendas.data_venda = '2021-01-23';

-- atividade 4: categorias dos produtos que foram vendidos
select distinct categoria.descricao
from categoria
inner join produto on categoria.idcategoria = produto.idcategoria
inner join vendas_has_produto on produto.idproduto = vendas_has_produto.idproduto;

-- atividade 5: vendas que nao sejam da categoria higiene pessoal
select distinct vendas.idvenda, vendas.data_venda
from vendas
inner join vendas_has_produto on vendas.idvenda = vendas_has_produto.idvenda
inner join produto on vendas_has_produto.idproduto = produto.idproduto
inner join categoria on produto.idcategoria = categoria.idcategoria
where categoria.descricao != 'Higiene pessoal';
