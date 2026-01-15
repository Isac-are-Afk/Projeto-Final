-- Usuários
insert into usuarios (nome, email, senha, saldo) 
VALUES
('Alice Silva', 'alice@email.com', 'senha123', 100.00),
('Bruno Costa', 'bruno@email.com', 'senha456', 250.00),
('Carla Mendes', 'carla@email.com', 'senha789', 500.00);

-- Narrativa
INSERT into narrativas (titulo, descricao) 
values
('A Guerra dos Reinos', 'Uma história interativa onde os jogadores decidem o destino de um reino medieval.');

-- Capítulos
insert into capitulos (id_narrativa, titulo, descricao, ordem) 
values
(1, 'Capítulo 1: A Decisão do Rei', 'O rei precisa decidir como lidar com o inimigo.', 1),
(1, 'Capítulo 2: A Batalha', 'O exército se prepara para enfrentar o inimigo.', 2);

-- Decisões do Capítulo 1
insert into decicoes (id_capitulo, descricao, odd) 
values
(1, 'O rei decide atacar o inimigo', 3.0),
(1, 'O rei decide negociar a paz', 1.5);

-- Decisões do Capítulo 2
insert into decicoes (id_capitulo, descricao, odd) 
values
(2, 'O exército avança com força total', 2.5),
(2, 'O exército recua para se reorganizar', 2.0);

-- Apostas dos usuários
insert into apostas_narrativas (id_aposta, id_usuario, id_capitulo, escolha, valor, resultado)
values
(1, 1, 1, 'O rei decide atacar o inimigo', 50.00, 'derrota'), -- Alice apostou na decisão errada
(2, 2, 1, 'O rei decide negociar a paz', 100.00, 'vitoria'), -- Bruno apostou na decisão certa
(3, 3, 1, 'O rei decide atacar o inimigo', 150.00, 'pendente'); -- Carla ainda não sabe o resultado

-- Resultado do Capítulo 1 (decisão vencedora)
insert into resultados (id_decisao, vencedora) 
values
(2, true); -- A decisão de negociar a paz foi a vencedora
-- Resultado do Capítulo 2 (ainda pendente)
-- (nenhum resultado inserido ainda)
