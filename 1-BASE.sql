-- Usuários (apostadores)
create table usuarios (
    id_usuario serial primary key,
    nome varchar(100) not null,
    email varchar(150) NOT null,
    senha varchar(200) NOT NULL,
    documento varchar(20),
    saldo numeric(12,2) DEFAULT 0,
    data_criacao timestamp DEFAULT CURRENT_TIMESTAMP
);

-- Jogos disponíveis (roleta, blackjack, caça-níquel, esportes, etc.)
create table jogos (
    id_jogo serial primary key,
    nome varchar(100) not NULL,
    tipo varchar(50) check (tipo in ('cassino','aposta_esportiva','poker','slots')),
    descricao TEXT,
    ativo boolean DEFAULT TRUE
);


-- Pagamentos (depósitos e saques)
create table pagamentos (
    id_pagamento serial primary key,
    id_usuario INT references usuarios(id_usuario),
    tipo VARCHAR(20) check (tipo in ('deposito','saque')),
    valor numeric(12,2) not null check (valor > 0),
    status VARCHAR(20) CHECK (status IN ('pendente','aprovado','recusado')),
    data_pagamento timestamp DEFAULT CURRENT_TIMESTAMP
);

-- Histórico de saldo (auditoria)
create TABLE historico_saldo (
    id_historico serial primary key,
    id_usuario int references usuarios(id_usuario),
    saldo_anterior numeric(12,2),
    saldo_atual numeric(12,2),
    motivo VARCHAR(100), -- ex: aposta narrativa, aposta esportiva, deposito, saque
    data_registro timestamp default CURRENT_TIMESTAMP
);

-- Eventos esportivos (para apostas esportivas)
create table eventos_esportivos (
    id_evento serial primary key,
    esporte VARCHAR(50),
    equipe1 VARCHAR(100),
    equipe2 VARCHAR(100),
    data_evento timestamp,
    resultado varchar(50) -- ex: "equipe1 venceu"
);

-- Promoções e bônus
create table promocoes (
    id_promocao serial primary key,
    nome varchar(100) not null,
    descricao text,
    bonus_percentual numeric(5,2),
    validade date
);

-- Aplicação de bônus em usuários
create table usuarios_promocoes (
    id serial primary key,
    id_usuario int references usuarios(id_usuario),
    id_promocao int references promocoes(id_promocao),
    data_aplicacao timestamp default CURRENT_TIMESTAMP
);

-- Logs de atividades (para segurança e auditoria)
create table logs_atividades (
    id_log serial primary key,
    id_usuario int references usuarios(id_usuario),
    acao varchar(100), -- ex: "login", "aposta realizada"
    detalhes text,
    data_acao timestamp default CURRENT_TIMESTAMP
);

-- Narrativas (historias interativas)
create table narrativas (
    id_narrativa serial primary key,
    titulo varchar(150) not null,
    descricao text,
    data_criacao timestamp default CURRENT_TIMESTAMP,
    ativa boolean default true
);

--capitulos da narrativa
create table capitulos (
    id_capitulo serial primary key,
    id_narrativa int references narrativas(id_narrativa),
    titulo varchar(150),
    descricao text,
    ordem int not null
);

-- apostas dos usuarios em decisoes
create table apostas_narrativas (
    id_aposta serial primary key,
    id_usuario int references usuarios(id_usuario),
    id_capitulo int references capitulos(id_capitulo),
    escolha varchar(150),
    valor numeric(12,2) not null check (valor > 0),
    resultado varchar(20) check (resultado IN ('vitoria','derrota','pendente')),
    premio numeric(12,2) default 0,
    data_aposta timestamp default CURRENT_TIMESTAMP
);

create table decicoes (
    id_decisao serial primary key,
    id_capitulo int references capitulos(id_capitulo),
    descricao text,
    odd numeric(5,2) not null,
    ativa boolean default true
);

create table resultados (
    id_resultado serial primary key,
    id_decisao int references decicoes(id_decisao),
    vencedora boolean,
    data_resultado timestamp default CURRENT_TIMESTAMP
);
