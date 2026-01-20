--criacao da tabela usuarios
--Id_usuario: Identificador unico do usuario (Chave primaria) do usuario usada para referenciar em outras tabelas e o identificar, "NOT NULL" indica que o campo nao pode estar vazio
-- nome varchar(100) not null, varchar usada para armazenar o nome do usuario, (100) define o tamanho maximo do campo
--documento varchar (20) sem o not null, indica que o usuario pode optar por nao fornecer o documento
-- saldo numeric(12,2) default 0, usado para armazenar o saldo do usuario, numeric(12,2) indica que o campo pode armazenar numeros com ate 12 digitos no total, sendo 2 deles decimais, "default 0" define que o valor padrao sera 0 caso nao seja especificado outro valor
--data criacao timestamp DEFAULT CURRENT_TIMESTAMP, usado para armazenar a data e hora em que o usuario foi criado, "DEFAULT CURRENT_TIMESTAMP" define que o valor padrao sera a data e hora atual no momento da criacao do registro


--criacao da tabela jogos
--id_jogo serial primary key, identificador unico do jogo (chave primaria) usado para referenciar em outras tabelas e o identificar
--tipo varchar(50) check usado para armazenar o tipo do jogo, "check (tipo in ('cassino','aposta_esportiva','poker','slots'))" define uma restricao que limita os valores possiveis para o campo tipo, garantindo que apenas os valores especificados possam ser inseridos
--descricao TEXT, usado para armazenar uma descricao detalhada do jogo, o tipo TEXT permite armazenar textos longos
--ativo boolean DEFAULT TRUE, usado para indicar se o jogo esta ativo ou nao, "DEFAULT TRUE" define que o valor padrao sera verdadeiro, indicando que o jogo esta ativo por padrao


--criacao da tabela pagamentos
--id_usuario INT references usuarios(id_usuario), cria uma relacao entre a tabela pagamentos e a tabela usuarios, "references usuarios(id_usuario)" indica que o campo id_usuario na tabela pagamentos referencia o campo id_usuario na tabela usuarios, estabelecendo uma chave estrangeira
--status check (status in ('pendente','aprovado','recusado')) define uma restricao que limita os valores possiveis para o campo status, garantindo que apenas os valores especificados possam ser inseridos


--criacao da tabela historico_saldo
--id_usuario int references usuarios(id_usuario), cria uma relacao entre a tabela historico_saldo e a tabela usuarios, "references usuarios(id_usuario)" indica que o campo id_usuario na tabela historico_saldo referencia o campo id_usuario na tabela usuarios, estabelecendo uma chave estrangeira
--saldo anterior numeric(12,2), usado para armazenar o saldo do usuario antes de fazer uma mudanca, numeric(12,2) indica que o campo pode armazenar numeros com ate 12 digitos no total, sendo 2 deles decimais
--saldo atual numeric(12,2), usado para armazenar o saldo do usuario apos fazer uma mudanca, numeric(12,2) indica que o campo pode armazenar numeros com ate 12 digitos no total, sendo 2 deles decimais
--motivo VARCHAR(100), usado para armazenar o motivo da mudanca no saldo, como aposta narrativa, aposta esportiva, deposito ou saque

--criacao da tabela eventos_esportivos
--data evento timestamp, usado para armazenar a data e hora em que o evento esportivo ocorrera

--criacao da tabela promocoes
--bonus percentual numeric(5,2), usado para armazenar o percentual de bonus oferecido pela promocao, numeric(5,2) indica que o campo pode armazenar numeros com ate 5 digitos no total, sendo 2 deles decimais
--validade date, usado para armazenar a data de validade da promocao, date e a data sem a hora

--criacao da tabela usuarios_promocoes
--id_usuario int references usuarios(id_usuario), cria uma relacao entre a tabela usuarios_promocoes e a tabela usuarios, "references usuarios(id_usuario)" indica que o campo id_usuario na tabela usuarios_promocoes referencia o campo id_usuario na tabela usuarios, estabelecendo uma chave estrangeira
--id_promocao int references promocoes(id_promocao), cria uma relacao entre a tabela usuarios_promocoes e a tabela promocoes, "references promocoes(id_promocao)" indica que o campo id_promocao na tabela usuarios_promocoes referencia o campo id_promocao na tabela promocoes, estabelecendo uma chave estrangeira
--criacao timestamp DEFAULT CURRENT_TIMESTAMP, usado para armazenar a data e hora em que o
--registro foi criado, "DEFAULT CURRENT_TIMESTAMP" define que o valor padrao sera a data e hora atual no momento da criacao do registro

--criacao da tabela logs_atividades 
--id_usuario int references usuarios(id_usuario), cria uma relacao entre a tabela logs_atividades e a tabela usuarios, "references usuarios(id_usuario)" indica que o campo id_usuario na tabela logs_atividades referencia o campo id_usuario na tabela usuarios, estabelecendo uma chave estrangeira
--acao varchar(100), sem o not null indica que o campo pode estar vazio se nao houver uma acao especifica a ser registrada
--data_acao timestamp DEFAULT CURRENT_TIMESTAMP, usado para armazenar a data e hora em que a acao ocorreu, "DEFAULT CURRENT_TIMESTAMP" define que o valor padrao sera a data e hora atual no momento da criacao do registro

--criacao da tabela narrativas
--ativa boolean default true e usado para indicar se a narrativa esta ativa ou nao, "default true" define que o valor padrao sera verdadeiro, indicado que a narrativa esta ativa por padrao

--criacao da tabela apostas_narrativas
--id_usuario int references usuarios(id_usuario), cria uma relacao entre a tabela apostas_narrativas e a tabela usuarios, "references usuarios(id_usuario)" indica que o campo id_usuario na tabela apostas_narrativas referencia o campo id_usuario na tabela usuarios, estabelecendo uma chave estrangeira
--valor numeric(12,2) not null check (valor > 0), usado para armazenar o valor apostado pelo usuario, numeric(12,2) indica que o campo pode armazenar numeros com ate 12 digitos no total, sendo 2 deles decimais, "not null" indica que o campo nao pode estar vazio, "check (valor > 0)" define uma restricao que garante que o valor apostado seja sempre maior que zero
--id_narrativa int references narrativas(id_narrativa), cria uma relacao entre a tabela apostas_narrativas e a tabela narrativas, "references narrativas(id_narrativa)" indica que o campo id_narrativa na tabela apostas_narrativas referencia o campo id_narrativa na tabela narrativas, estabelecendo uma chave estrangeira
--data_aposta timestamp DEFAULT CURRENT_TIMESTAMP, usado para armazenar a data e hora em que a aposta foi feita, "DEFAULT CURRENT_TIMESTAMP" define que o valor padrao sera a data e hora atual no momento da criacao do registro

--criacao da tabela capitulos
--ordem int not null, usado para armazenar a ordem do capitulo dentro da narrativa, "not null" indica que o campo nao pode estar vazio
--descricao text NOT NULL, usado para armazenar a descricao detalhada do texto que sera exibido no capitulo, "NOT NULL" indica que o campo nao pode estar vazio

--criacao da tabela decicoes
--odd numeric(5,2) not null check (odd > 1.0), usado para armazenar a odd associada a decisao, numeric(5,2) indica que o campo pode armazenar numeros com ate 5 digitos no total, sendo 2 deles decimais, "not null" indica que o campo nao pode estar vazio, "check (odd > 1.0)" define uma restricao que garante que a odd seja sempre maior que 1.0
--ativa boolean default true, usado para indicar se a decisao esta ativa ou nao, "default true" define que o valor padrao sera verdadeiro, indicando que a decisao esta ativa por padrao

--criacao da tabela resultados
--vencedora boolean, usado para indicar se a decisao foi a vencedora ou nao
--data_resultado timestamp DEFAULT CURRENT_TIMESTAMP, usado para armazenar a data e hora em que o resultado foi registrado, "DEFAULT CURRENT_TIMESTAMP" define que o valor padrao sera a data e hora atual no momento da criacao do registro
--id decisao it references decicoes(id_decisao), cria uma relacao entre a tabela resultados e a tabela decicoes, "references decicoes(id_decisao)" indica que o campo id_decisao na tabela resultados referencia o campo id_decisao na tabela decicoes, estabelecendo uma chave estrangeira