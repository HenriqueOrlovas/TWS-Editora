create database if not exists sistema;
use sistema;
create table if not exists pessoa(
	id_pes int auto_increment,
    nome_pes varchar(100) not null,
    rg_pes char(9) not null unique,
    data_nasc_pes date,
    primary key(id_pes)
  );
  
  create table if not exists cnh(
	id_cnh int auto_increment,
    num_cnh char(9) not null unique,
    validade_cnh date not null,
    id_pes int not null unique,
    primary key (id_cnh),
    foreign key(id_pes) references pessoa (id_pes)
 );   
 
 insert into pessoa (nome_pes, rg_pes, data_nasc_pes)values
 ('Emilly Magela','542186351','1526-01-02'),
 ('Suzan Marry','551478952','1826-04-08'),
 ('Paula Fastino','254863145', '1999-10-01');
 
 select * from pessoa;
 
 insert into cnh (num_cnh,  validade_cnh, id_pes) values
 ('254821367','2000-03-06',3);

 ##insert quando a pessoa nao esta cadrastrada no banco 
  insert into pessoa (nome_pes, rg_pes, data_nasc_pes)values
 ('Mayra Silva','655821478','1556-01-02');
 insert into cnh (num_cnh,  validade_cnh, id_pes) values
 ('541236971','2080-03-06',last_insert_id());
 
 delete from pessoa where id_pes=3;
 ##o padrão é o modo restart, o registro pai não pode
 ##ser excluido enquanto houver resgistro filho 
 ## resumindo você não pode apagar alguem da tabela pessoa se ainda tiver cadrastro em uma chave estrageira 
 
 select * from cnh;
 delete from cnh where id_cnh=4;
 
 