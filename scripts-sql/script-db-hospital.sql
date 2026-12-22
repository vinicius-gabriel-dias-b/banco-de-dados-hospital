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

insert into medico values ('123456-MG', '11122233344', '34-3333-1111', '34-99999-1111', '34-3333-2222',
							'João Naves', 10000.00, 'João Naves', 100,
							38000, 'Uberlândia', 'Minas Gerais');
insert into medico values ('234567-MG', '22233344455', '34-3333-3333', '34-99999-2222', '34-3333-4444',
							'Rondon Pacheco', 11000.00, 'Rondon Pacheco', 100,
							38100, 'Uberlândia', 'Minas Gerais');
insert into medico values ('345678-SP', '33344455566', '34-3333-5555', '11-99999-3333', '34-3333-6666',
							'Afonso Pena', 12000.00, 'Afonso Pena', 100,
							38200, 'São Paulo', 'São Paulo');
insert into medico values ('456789-MG', '44455566677', '34-3333-7777', '34-99999-4444', '34-3333-8888',
							'Floriano Peixoto', 13000.00, 'Floriano Peixoto', 100,
							38300, 'Uberlândia', 'Minas Gerais');
insert into medico values ('567890-MG', '55566677788', '34-3333-9999', '34-99999-5555', '34-3333-0000',
							'Getúlio Vargas', 14000.00, 'Getúlio Vargas', 100,
							38400, 'Uberlândia', 'Minas Gerais');

insert into setor values ('Card', 'Cardiologia', '123456-MG', '01-01-2000');
insert into setor values ('Neuro', 'Neurologia', '234567-MG', '01-01-2000');
insert into setor values ('Endo', 'Endocrinologia', '345678-SP', '01-01-2000');
insert into setor values ('Ped', 'Pediatria', '456789-MG', '01-01-2000');
insert into setor values ('Geri', 'Geriatria', '567890-MG', '01-01-2000');

insert into procedimento values (00000, 'Cirurgia cardiovascular', 15000.00, 'Card');
insert into procedimento values (00001, 'Encefalograma', 100.00, 'Neuro');
insert into procedimento values (00002, 'Palpação da tireoide', 100.00, 'Endo');
insert into procedimento values (00003, 'Teste do pezinho', 0.00, 'Ped');
insert into procedimento values (00004, 'Avaliação geriátrica ampla', 300.00, 'Geri');

insert into material values (00000000, 'Brasileira', 'Seringa');
insert into material values (11111111, 'Brasileira', 'Esparadrapo');
insert into material values (22222222, 'Estadunidense', 'Bisturi');
insert into material values (33333333, 'Brasileira', 'Recipiente de coleta');
insert into material values (44444444, 'Brasileira', 'Agulha');

insert into trabalha values ('Card', '123456-MG', 'Cardiologista');
insert into trabalha values ('Neuro', '234567-MG', 'Neurologista');
insert into trabalha values ('Endo', '345678-SP', 'Endocrinologista');
insert into trabalha values ('Ped', '456789-MG', 'Pediatra');
insert into trabalha values ('Geri', '567890-MG', 'Geriatra');

insert into utiliza values (00000, 22222222);
insert into utiliza values (00001, 00000000);
insert into utiliza values (00002, 11111111);
insert into utiliza values (00003, 44444444);
insert into utiliza values (00004, 33333333);


--c)
create view view_med_espec as
	select
		m.nome as nome_medico,
		e.especialidade,
		s.nome as nome_setor
			from medico m join trabalha e on m.crm = e.crm
						  join setor s on e.sigla = s.sigla;
--Não fiz a segunda parte de inserir usando a visão como tabela base
--porque, em todos os lugares que olhei, não é possível inserir em visão
--que tenham junções de tabelas, o que é diferente no exercício seguinte.

--d)
create view dados_medico as
	select
		crm, cpf, nome, salario
			from medico;

insert into dados_medico values ('678901-MG', '88899900011', 'Manoel dos Santos', 15000.00);
insert into dados_medico values ('789012-MG', '99900011122', 'Alexandre Ribeiro', 16000.00);
insert into dados_medico values ('890123-MG', '00011122233', 'José Paes', 17000.00);

--e)
update dados_medico set salario = 18000.00
	where crm = '890123-MG';

--f)
select m.nome from material m join utiliza u on m.cod_mat = u.cod_mat
				where u.cod_mat is null;

--g)
select count(*) from medico;

--h)
select s.nome as nome_setor,
	   m.nome as medico_gestor
	   		from setor s join medico m on s.crm = m.crm;
--Tive dificuldades nessa questão porque, na minha cabeça, a solução seria
--criar uma tabela específica para um médico gestor, já que a primary key
--do médico é o CRM e a primary key do médico gestor de setor também seria.
--Em novas contratações de médicos não gestores, a primary key seria um problema.

--i)
select p.nome as nome_procedimento,
	count(u.cod_mat) as qtd_materiais
		from procedimento p join utiliza u on p.cod_proc = u.cod_proc
group by p.nome;
	
--j)
select s.nome as nome_setor
	from setor s join procedimento p on s.sigla = p.sigla
		where p.cod_proc is null;

--k)
select s.nome as nome_setor, avg (m.salario) as salario_media
	from setor s join medico m on s.crm = m.crm
group by s.nome;

--l)
select nome, custo
	from procedimento
		where custo = (select min(custo) from procedimento);

--m)
select nome, salario
	from medico
		where salario = (select max(salario) from medico);

--n)
select s.nome
	from setor s join trabalha t on s.sigla = t.sigla
		where t.crm is null;





select * from setor;
select * from medico;
select * from trabalha;
select * from material;
select * from utiliza;
select * from procedimento;
select * from view_med_espec;
select * from dados_medico;
