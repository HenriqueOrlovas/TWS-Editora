create table Cargo(
cod_cargo int not null auto_increment,
nome_cargo varchar(30) not null,
constraint pk_cargo  primary key (cod_cargo),
constraint un_nome_cargo unique key (nome_cargo)
);

select Cargo.nome_cargo, Funcionario.nome_func from cargo inner join Funcionario on Cargo.cod_cargo = Funcionario.cod_cargo; /* Select usando inner join, retorna os dados da intersecção*/
select cargo.nome_cargo, funcionario.nome_func from cargo, funcionario where cargo.cod_cargo = funcionario.cod_cargo; /* Select usando clausula where*/
select funcionario.nome_func, cargo.nome_cargo, dependente.nome_dep from cargo inner join funcionario on cargo.cod_cargo = funcionario.cod_cargo inner join dependente on funcionario.cod_func = dependente.cod_func; /* Inner join retornando dados completos*/
select Cargo.nome_cargo, Funcionario.nome_func from cargo left join Funcionario on Cargo.cod_cargo = Funcionario.cod_cargo; /* Select usando left join, retorna tudo, inclusive os dados nulos, que está a esquerda */
select Cargo.nome_cargo, Funcionario.nome_func from cargo right join Funcionario on Cargo.cod_cargo = Funcionario.cod_cargo; /* Retornado dados à direita, utilizando right join */
 select funcionario.nome_func, cargo.nome_cargo, dependente.nome_dep from cargo inner join funcionario on cargo.cod_cargo = funcionario.cod_cargo inner join dependente on funcionario.cod_func = dependente.cod_func; 
 select funcionario.nome_func, cargo.nome_cargo, dependente.nome_dep from cargo inner join funcionario on cargo.cod_cargo = funcionario.cod_cargo left join dependente on funcionario.cod_func = dependente.cod_func; 
create table Funcionario(
cod_func int not null auto_increment,
cod_cargo int not null,
nome_func varchar(50) not null,
salario_func float not null default 0.00,
rg_func int not null,

constraint pk_func primary key (cod_func),
constraint fk_cargo foreign key (cod_cargo) references cargo(cod_cargo),
constraint un_rg unique key (rg_func)
);

create table Dependente(
cod_dep int not null,
cod_func int not null,
nome_dep varchar(30) not null,
constraint pk_dep primary key (cod_dep),
constraint fk_func foreign key (cod_func) references Funcionario(cod_func)
);


select * from Funcionario;
select * from Cargo;
select * from Dependente;