--select from resultados;
-- -- Lista todo os resultados das apostas apos os jogos

-- select id_usuario, nome, email, saldo from usuarios
-- lista todos os usuarios com nome, email e saldo

--select nome, saldo from usuarios where saldo > 100;
-- lista os usuarios com saldo maior que 100

-- select id_jogo, nome, tipo from jogos where ativo = true;
-- lista os jogos que estao ativos

-- select tipo, count(*) as total from jogos group by tipo;
-- conta quantos jogos existem por tipo

-- select id_pagamento, id_usuario, valor, data_pagamento from pagamentos where tipo = 'deposito' and status = 'aprovado';
-- lista os depositos que foram aprovados

-- select id_usuario, sum(valor) as total_depositado from pagamentos where tipo = 'deposito' and status = 'aprovado' group by id_usuario;
-- total depositado por cada usuario

-- select id_usuario, saldo_anterior, saldo_atual, motivo, data_registro from historico_saldo order by data_registro desc;
-- ultimas alteracoes de saldo de cada usuario

-- select id_evento, esporte, equipe1, equipe2, data_evento from eventos_esportivos where resultado is null;
-- lista os proximos eventos que ainda nao tem resultado

-- select esporte, equipe1, equipe2, resultado from eventos_esportivos where resultado is not null;
-- busca os eventos que ja foram concluidos
--is null significa que o campo esta vazio, ou seja, nao ha resultado registrado para aquele evento ainda

-- select id_promocao, nome, descricao, bonus_percentual, validade from promocoes where validade >= current_date;
-- lista as promocoes que ainda estao validas
--where validade >= current_date significa que a data de validade da promocao e maior ou igual a data atual, ou seja, a promocao ainda esta valida

-- select nome, bonus_percentual from promocoes where validade >= current_date;
-- lista as promocoes validas hoje

--select titulo, descricao, ordem, from capotiulos where id_narrativa = 1 order by ordem;
--order by ordem significa que os capitulos serao listados em ordem crescente com base no campo ordem, garantindo que o primeiro capitulo da narrativa seja exibido primeiro, seguido pelos capitulos subsequentes na sequencia correta.

-- select u.nome, p.nome as promocao, up.data_aplicacao from usuarios_promocoes up join usuarios u on up.id_usuario = u.id_usuario join promocoes p on up.id_promocao = p.id_promocao;
-- ver quais usuarios receberam promocoes

--select r.id_resultado, d.descricao , r.vencedora, r.data_resultado from resultados r join decicoes d on r.id_decisao = d.id_decisao;
-- lista os resultados das apostas com a descricao da decisao escolhida pelo usuario
--join e usado para combinar registros de duas ou mais tabelas com base em uma condicao relacionada entre elas, neste caso, estamos combinando a tabela resultados (r) com a tabela decicoes (d) onde o id_decisao em resultados corresponde ao id_decisao em decicoes, permitindo acessar a descricao da decisao associada a cada resultado
--where r.vencedora = true;
--filtra os resultados para mostrar apenas aqueles onde a decisao foi vencedora, ou seja, onde o campo vencedora na tabela resultados e verdadeiro (true)

--select e.esporte, e.equipe1, e.equipe2, e.data_evento, e.resultado count (a.id_aposta) as total_apostas from eventos_esportivos e left join apostas_esportivas a on e.id_evento = a.id_evento group by e.id_evento;
-- lista os eventos esportivos com o total de apostas feitas em cada evento
--count(a.id_aposta) as total_apostas conta o numero de apostas associadas a cada evento esportivo, atribuindo esse valor a uma nova coluna chamada total_apostas
--left join e usado para combinar registros de duas tabelas, neste caso, estamos combinando a tabela eventos_esportivos (e) com a tabela apostas_esportivas (a) com base na condicao de que o id_evento em eventos_esportivos corresponde ao id_evento em apostas_esportivas, garantindo que todos os eventos esportivos sejam listados, mesmo que nao haja apostas associadas a eles
--group by e.id_evento agrupa os resultados com base no id_evento, garantindo que cada evento esportivo seja listado apenas uma vez, com o total de apostas calculado para esse evento

--select n.titulo AS narrativa, c.titulo AS capitulo, d.descricao AS decisao, count(a.id_aposta) AS total_apostas from narrativas n join capitulos c on n.id_narrativa = c.id_narrativa join decicoes d on c.id_capitulo = d.id_capitulo left join apostas_narrativas a on d.id_decisao = a.escolha group by n.id_narrativa, c.id_capitulo, d.id_decisao order by n.id_narrativa, c.ordem;
-- lista as narrativas, capitulos e decisoes com o total de apostas feitas em cada
--left join e usado para combinar registros de duas tabelas, neste caso, estamos combinando a tabela decicoes (d) com a tabela apostas_narrativas (a) com base na condicao de que o id_decisao em decicoes corresponde ao escolha em apostas_narrativas, garantindo que todas as decisoes sejam listadas, mesmo que nao haja apostas associadas a elas
--group by n.id_narrativa, c.id_capitulo, d.id_decisao agrupa os resultados com base no id_narrativa, id_capitulo e id_decisao, garantindo que cada combinacao unica de narrativa, capitulo e decisao seja listada apenas uma vez, com o total de apostas calculado para essa combinacao
--order by n.id_narrativa, c.ordem ordena os resultados primeiro pelo id_narrativa e depois pela ordem do capitulo dentro de cada narrativa, garantindo que os capitulos sejam exibidos na sequencia correta dentro de cada narrativa

