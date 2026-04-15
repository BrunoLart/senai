use mercado;

-- criando a tabela de vendedores
create table vendedores (
    idvendedor int not null primary key auto_increment,
    nome varchar(100),
    salario decimal(10,2)
);

-- criando a tabela para guardar vendedores desligados
create table vendedores_desligados (
    idvendedor int,
    nome varchar(100),
    salario decimal(10,2)
);

-- trigger 1: impede que o salario seja menor que o atual na atualizacao
delimiter $$
create trigger trg_salario_update
before update on vendedores
for each row
begin
    if new.salario < old.salario then
        signal sqlstate '45000'
        set message_text = 'salario nao pode ser menor que o atual';
    end if;
end$$
delimiter ;

-- trigger 2: salario inicial nao pode ser menor que 1200
delimiter $$
create trigger trg_salario_insert
before insert on vendedores
for each row
begin
    if new.salario < 1200 then
        signal sqlstate '45000'
        set message_text = 'salario inicial nao pode ser menor que 1200';
    end if;
end$$
delimiter ;

-- trigger 3: ao deletar vendedor salva os dados na tabela desligados
delimiter $$
create trigger trg_vendedor_delete
after delete on vendedores
for each row
begin
    insert into vendedores_desligados values (old.idvendedor, old.nome, old.salario);
end$$
delimiter ;

-- testando insercoes validas
insert into vendedores values (1, 'Joao', 1500.00);
insert into vendedores values (2, 'Maria', 2000.00);

-- testando update valido
update vendedores set salario = 2500.00 where idvendedor = 1;

-- testando delete (deve ir para desligados)
delete from vendedores where idvendedor = 2;

-- verificando a tabela desligados
select * from vendedores_desligados;
