use mercado;

-- total de escova dental vendida
select sum(quantidade) as total_venda_escovas
from vendas_has_produto
inner join produto on vendas_has_produto.idproduto = produto.idproduto
where produto.descricao = 'Escova dental';

-- valor total da venda de id 2 (preco x quantidade)
select sum(produto.preco * vendas_has_produto.quantidade) as valor_total_venda
from vendas_has_produto
inner join produto on vendas_has_produto.idproduto = produto.idproduto
where vendas_has_produto.idvenda = 2;

-- produtos de higiene pessoal cuja descricao termine com dental
select produto.*, categoria.descricao
from produto
inner join categoria on produto.idcategoria = categoria.idcategoria
where categoria.descricao = 'Higiene pessoal'
and produto.descricao like '%dental';

-- produtos da categoria higiene pessoal ou limpeza
select * from produto
inner join categoria on produto.idcategoria = categoria.idcategoria
where categoria.descricao = 'Higiene pessoal'
or categoria.descricao = 'Limpeza';

-- media dos valores dos produtos da venda do dia 23/01
select avg(produto.preco) as media_produtos
from produto
inner join vendas_has_produto on produto.idproduto = vendas_has_produto.idproduto
inner join vendas on vendas_has_produto.idvenda = vendas.idvenda
where vendas.data_venda = '2021-01-23';

-- produtos que nao sejam de cama mesa e banho nem limpeza
select * from produto
inner join categoria on produto.idcategoria = categoria.idcategoria
where categoria.descricao not in ('Cama, mesa e banho', 'Limpeza');

-- produto com maior preco cadastrado
select descricao, preco
from produto
where preco = (select max(preco) from produto);

-- produto mais vendido no total
select idproduto, sum(quantidade) as Total_de_Vendas
from vendas_has_produto
group by idproduto
order by Total_de_Vendas desc
limit 1;

-- dia com menor quantidade de produtos vendidos
select vendas.idvenda, vendas.data_venda, sum(quantidade) as Quantidade_Vendida
from vendas
inner join vendas_has_produto on vendas.idvenda = vendas_has_produto.idvenda
group by vendas.idvenda
order by Quantidade_Vendida asc
limit 1;

-- categorias que tiveram produtos vendidos
select produto.idproduto, categoria.descricao as NomeCategoria
from produto
inner join categoria on produto.idcategoria = categoria.idcategoria
inner join vendas_has_produto on produto.idproduto = vendas_has_produto.idproduto;

-- total de produtos vendidos entre os dias 08/07 e 10/07
select sum(quantidade) as total_qtd_vendas
from vendas_has_produto
inner join vendas on vendas_has_produto.idvenda = vendas.idvenda
where vendas.data_venda between '2021-07-08' and '2021-07-10';
