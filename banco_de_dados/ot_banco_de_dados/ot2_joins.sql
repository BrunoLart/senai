use mercado;

-- criando a tabela produto com chave estrangeira para categoria
create table produto (
    idproduto int not null primary key auto_increment,
    descricao varchar(45),
    preco decimal(5,2) null,
    idcategoria int,
    constraint fkcategoria foreign key (idcategoria)
    references categoria (idcategoria)
);

-- inserindo os produtos
insert into produto values (1, 'Escova dental', 3.50, 1);
insert into produto values (2, 'Creme dental', 2.90, 1);
insert into produto values (3, 'Presunto', 4.99, 4);
insert into produto values (4, 'Lencol 180 fios', 85.80, 3);
insert into produto values (5, 'Desinfetante', 6.99, 2);

-- atividade 1: todos os produtos da categoria higiene pessoal
select * from produto
inner join categoria on produto.idcategoria = categoria.idcategoria
where categoria.descricao = 'Higiene pessoal';

-- atividade 2: preco e categoria dos produtos de limpeza
select produto.preco, categoria.descricao
from produto
inner join categoria on produto.idcategoria = categoria.idcategoria
where categoria.descricao = 'Limpeza';

-- atividade 3: descricao do produto, preco e nome da categoria de todos
select produto.descricao, produto.preco, categoria.descricao
from produto
inner join categoria on produto.idcategoria = categoria.idcategoria;

-- atividade 4: produtos que nao sejam da categoria frios e laticinios
select * from produto
inner join categoria on produto.idcategoria = categoria.idcategoria
where categoria.descricao != 'Frios e laticinios';

-- atividade 5: todas as categorias com seus produtos (inclusive sem produto)
select categoria.idcategoria, categoria.descricao, produto.descricao
from categoria
left join produto on categoria.idcategoria = produto.idcategoria;
