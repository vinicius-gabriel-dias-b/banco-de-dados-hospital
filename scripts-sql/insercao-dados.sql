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
