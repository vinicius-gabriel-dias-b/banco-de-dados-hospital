create table medico
(crm char (40),
cpf char (40),
telefone_res varchar (15),
telefone_cel varchar (15),
telefone_consultorio varchar (15),
nome varchar (40),
salario float,
rua varchar (30),
numero integer,
cep integer,
cidade varchar (20),
estado varchar (20),
primary key (crm)
);

create table setor
(sigla varchar (5),
nome varchar (40),
crm char (40),
data_inicio date,
primary key (sigla),
foreign key (crm) references medico (crm)
);

create table procedimento
(cod_proc integer,
nome varchar (40),
custo float,
sigla varchar (5),
primary key (cod_proc),
foreign key (sigla) references setor (sigla)
);

create table material
(cod_mat integer,
nacionalidade varchar (20),
nome varchar (40),
primary key (cod_mat)
);

create table trabalha
(sigla varchar (5) references setor (sigla),
crm char (40) references medico (crm),
especialidade varchar (20),
primary key (sigla, crm)
);

create table utiliza
(cod_proc integer references procedimento (cod_proc),
cod_mat integer references material (cod_mat),
primary key (cod_proc, cod_mat)
);
