-- Questão 1

CREATE TABLE Pessoa (
    ID varchar (8),
    nome varchar (20),
    sobrenome varchar (20),
    idade numeric (4,0),
    check (idade > 0)
);

-- Questão 2
ALTER TABLE Pessoa
ADD CONSTRAINT UQ_Pessoa
UNIQUE (ID, nome, sobrenome);


-- Questão 3
alter table Pessoa 
alter column idade numeric(4,0) not null;


-- Questão 4
create table Endereco (
	ID_endereco varchar(8) primary key,
	rua varchar(40);
)

alter table Pessoa
add endereco varchar(40);

alter table Pessoa
add constraint fk_pessoa_endereco
foreign key (endereco) references Endereco(ID);
