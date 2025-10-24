create table if not exists veiculo(
	id_vec int auto_increment,
    placa_vec char(7),
    modelo_vec varchar(100), 
    marca_vec varchar(100),
    id_pes int not null,
    primary key(id_vec),
    foreign key(id_pes) references pessoas(id_pes)
    on delete cascade);
    
    /*
    Restrict:rejeita a exclusoa do registro pai ate os  registro filhos serem exluidos primeiro.
    cascade:exclui os registro filhos quando o registro pai for excluido
    set null: coloca o valor nulo na chave estrangeira, quando o registro pai for excluido 
    set defalt: estabele um valor padrão para quando o elemento pai for excluido
    */
insert into veiculo(pala_vec, modelo_vec, marca_vec, id_pes)values
('jhgt73o','Chevette',"Chevrolet",1),
('gdhv542','Opala',"Chevrolet",3),
('Mcut23f','Corolla',"Toyota",4);

select pessoa pessoa.*,veiculo.* from pessoa inner join 
    
    
    
    

 