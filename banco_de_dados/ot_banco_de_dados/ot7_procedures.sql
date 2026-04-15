use mercado;

-- procedure 1: atualiza o preco de um produto pelo id
delimiter $$
create procedure atualizar_preco(in p_idproduto int, in p_novo_preco decimal(5,2))
begin
    update produto set preco = p_novo_preco
    where idproduto = p_idproduto;
end$$
delimiter ;

-- chamando a procedure para alterar o preco do produto 1
call atualizar_preco(1, 4.80);

-- verificando o resultado
select * from produto where idproduto = 1;

-- procedure 2: aumenta o preco de todos os produtos em 10%
delimiter $$
create procedure aumentar_preco_todos()
begin
    update produto set preco = preco * 1.10;
end$$
delimiter ;

-- chamando a procedure
call aumentar_preco_todos();

-- verificando todos os precos
select * from produto;

-- procedure 3: soma a quantidade vendida e aumenta o preco nessa porcentagem
delimiter $$
create procedure aumentar_por_quantidade(in p_idproduto int)
begin
    declare v_quantidade int;

    -- pega a soma total vendida do produto
    select sum(quantidade) into v_quantidade
    from vendas_has_produto
    where idproduto = p_idproduto;

    -- aumenta o preco pelo percentual da quantidade vendida
    update produto
    set preco = preco * (1 + v_quantidade / 100)
    where idproduto = p_idproduto;
end$$
delimiter ;

-- chamando para cada produto com vendas registradas
call aumentar_por_quantidade(1);
call aumentar_por_quantidade(2);
call aumentar_por_quantidade(4);

-- verificando o resultado final
select idproduto, descricao, quantidade_vendido, preco
from produto
inner join (
    select idproduto as pid, sum(quantidade) as quantidade_vendido
    from vendas_has_produto
    group by idproduto
) as totais on produto.idproduto = totais.pid;
