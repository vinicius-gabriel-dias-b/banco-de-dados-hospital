create view view_med_espec as
	select
		m.nome as nome_medico,
		e.especialidade,
		s.nome as nome_setor
			from medico m join trabalha e on m.crm = e.crm
						  join setor s on e.sigla = s.sigla;

create view dados_medico as
	select
		crm, cpf, nome, salario
			from medico;

insert into dados_medico values ('678901-MG', '88899900011', 'Manoel dos Santos', 15000.00);
insert into dados_medico values ('789012-MG', '99900011122', 'Alexandre Ribeiro', 16000.00);
insert into dados_medico values ('890123-MG', '00011122233', 'José Paes', 17000.00);

update dados_medico set salario = 18000.00
	where crm = '890123-MG';

select m.nome from material m join utiliza u on m.cod_mat = u.cod_mat
				where u.cod_mat is null;

select count(*) from medico;

select s.nome as nome_setor,
	   m.nome as medico_gestor
	   		from setor s join medico m on s.crm = m.crm;

select p.nome as nome_procedimento,
	count(u.cod_mat) as qtd_materiais
		from procedimento p join utiliza u on p.cod_proc = u.cod_proc
group by p.nome;
	
select s.nome as nome_setor
	from setor s join procedimento p on s.sigla = p.sigla
		where p.cod_proc is null;

select s.nome as nome_setor, avg (m.salario) as salario_media
	from setor s join medico m on s.crm = m.crm
group by s.nome;

select nome, custo
	from procedimento
		where custo = (select min(custo) from procedimento);

select nome, salario
	from medico
		where salario = (select max(salario) from medico);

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
