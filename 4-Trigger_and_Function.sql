-- Função que será chamada pelo trigger
CREATE OR REPLACE FUNCTION atualizar_saldo_aposta()
RETURNS TRIGGER AS $$
DECLARE
    saldo_antigo NUMERIC(12,2);
    saldo_novo NUMERIC(12,2);
BEGIN
    -- Pega o saldo atual do usuário
    SELECT saldo INTO saldo_antigo
    FROM usuarios
    WHERE id_usuario = NEW.id_usuario;

    -- Se a aposta foi vitória, adiciona o prêmio
    IF NEW.resultado = 'vitoria' THEN
        saldo_novo := saldo_antigo + NEW.premio;
    -- Se foi derrota, subtrai o valor apostado
    ELSIF NEW.resultado = 'derrota' THEN
        saldo_novo := saldo_antigo - NEW.valor;
    ELSE
        RETURN NEW; -- Se ainda está pendente, não faz nada
    END IF;

    -- Atualiza o saldo do usuário
    UPDATE usuarios
    SET saldo = saldo_novo
    WHERE id_usuario = NEW.id_usuario;

    -- Registra no histórico
    INSERT INTO historico_saldo (id_usuario, saldo_anterior, saldo_atual, motivo)
    VALUES (NEW.id_usuario, saldo_antigo, saldo_novo, 'Resultado de aposta narrativa');

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger que chama a função após atualização de aposta
CREATE TRIGGER trg_atualizar_saldo_aposta
AFTER UPDATE OF resultado ON apostas_narrativas
FOR EACH ROW
EXECUTE FUNCTION atualizar_saldo_aposta();

-- trigger feito para deixar mais pratico a atualização do saldo dos usuários apos o resultado das apostas narrativas serem decididas.
-- Assim que o resultado de uma aposta é atualizado para 'vitoria' ou 'derrota', o saldo do usuário é ajustado automaticamente e o histórico é registrado.
--Um registro e criado na tabela historico_saldo para auditoria.