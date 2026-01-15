select*from resultados;
-- Listar todos os usuários com saldo
SELECT id_usuario, nome, email, saldo
FROM usuarios;

-- Buscar usuários com saldo maior que 100
SELECT nome, saldo
FROM usuarios
WHERE saldo > 100;
-- Listar jogos ativos
SELECT id_jogo, nome, tipo
FROM jogos
WHERE ativo = TRUE;

-- Contar quantos jogos existem por tipo
SELECT tipo, COUNT(*) AS total
FROM jogos
GROUP BY tipo;
-- Listar depósitos aprovados
SELECT id_pagamento, id_usuario, valor, data_pagamento
FROM pagamentos
WHERE tipo = 'deposito' AND status = 'aprovado';

-- Total depositado por cada usuário
SELECT id_usuario, SUM(valor) AS total_depositado
FROM pagamentos
WHERE tipo = 'deposito' AND status = 'aprovado'
GROUP BY id_usuario;
-- Últimas alterações de saldo de cada usuário
SELECT id_usuario, saldo_anterior, saldo_atual, motivo, data_registro
FROM historico_saldo
ORDER BY data_registro DESC;
-- Listar próximos eventos sem resultado
SELECT id_evento, esporte, equipe1, equipe2, data_evento
FROM eventos_esportivos
WHERE resultado IS NULL;

-- Buscar eventos já concluídos
SELECT esporte, equipe1, equipe2, resultado
FROM eventos_esportivos
WHERE resultado IS NOT NULL;
-- Listar promoções válidas
SELECT id_promocao, nome, descricao, bonus_percentual, validade
from promocoes
where validade >= CURRENT_DATE;
-- Listar promoções válidas hoje
SELECT nome, bonus_percentual
FROM promocoes
WHERE validade >= CURRENT_DATE;
-- Ver quais usuários receberam promoções
SELECT u.nome, p.nome AS promocao, up.data_aplicacao
FROM usuarios_promocoes up
JOIN usuarios u ON up.id_usuario = u.id_usuario
JOIN promocoes p ON up.id_promocao = p.id_promocao;
-- Últimas ações dos usuários
SELECT id_usuario, acao, detalhes, data_acao
FROM logs_atividades
ORDER BY data_acao DESC;
-- Listar narrativas ativas
SELECT id_narrativa, titulo, descricao
FROM narrativas
WHERE ativa = TRUE;
-- Listar capítulos de uma narrativa específica
SELECT titulo, descricao, ordem
FROM capitulos
WHERE id_narrativa = 1
ORDER BY ordem;
-- Listar apostas pendentes
SELECT id_usuario, id_capitulo, escolha, valor
FROM apostas_narrativas
WHERE resultado = 'pendente';

-- Total apostado por usuário em narrativas
SELECT id_usuario, SUM(valor) AS total_apostado
FROM apostas_narrativas
GROUP BY id_usuario;
-- Listar decisões de um capítulo
SELECT id_decisao, descricao, odd
FROM decicoes
WHERE id_capitulo = 1;
-- Ver qual decisão foi vencedora em cada capítulo
SELECT r.id_resultado, d.descricao, r.vencedora, r.data_resultado
FROM resultados r
JOIN decicoes d ON r.id_decisao = d.id_decisao
WHERE r.vencedora = TRUE;
SELECT u.nome,
       SUM(CASE WHEN p.tipo = 'deposito' AND p.status = 'aprovado' THEN p.valor ELSE 0 END) AS total_depositos,
       SUM(CASE WHEN p.tipo = 'saque' AND p.status = 'aprovado' THEN p.valor ELSE 0 END) AS total_saques
FROM usuarios u
LEFT JOIN pagamentos p ON u.id_usuario = p.id_usuario
GROUP BY u.nome
ORDER BY total_depositos DESC;
SELECT e.esporte, e.equipe1, e.equipe2, e.data_evento, e.resultado,
       COUNT(a.id_aposta) AS total_apostas,
       SUM(a.valor) AS valor_total_apostado
FROM eventos_esportivos e
LEFT JOIN apostas_narrativas a ON e.id_evento = a.id_capitulo -- se vincular capítulos a eventos
GROUP BY e.id_evento, e.esporte, e.equipe1, e.equipe2, e.data_evento, e.resultado
ORDER BY valor_total_apostado DESC;
SELECT n.titulo AS narrativa, c.titulo AS capitulo, d.descricao AS decisao,
       COUNT(a.id_aposta) AS total_apostas,
       SUM(a.valor) AS valor_total_apostado
FROM narrativas n
JOIN capitulos c ON n.id_narrativa = c.id_narrativa
JOIN decicoes d ON c.id_capitulo = d.id_capitulo
LEFT JOIN apostas_narrativas a ON c.id_capitulo = a.id_capitulo AND a.escolha = d.descricao
GROUP BY n.titulo, c.titulo, d.descricao;