DELIMITER $$

CREATE PROCEDURE excluir_exercicio(
    IN p_pergunta TEXT,
    OUT p_mensagem VARCHAR(100)
)
BEGIN
    DECLARE v_id_exercicio INT;

    -- Buscar o ID do exercício
    SELECT id_exercicio INTO v_id_exercicio FROM exercicios WHERE pergunta = p_pergunta;

    IF v_id_exercicio IS NULL THEN
        SET p_mensagem := 'Exercício não encontrado.';
    ELSE
        -- Verificar se o exercício já foi respondido
        IF EXISTS (
            SELECT 1 FROM respostas WHERE id_exercicio = v_id_exercicio
        ) THEN
            SET p_mensagem := 'Exercício já tem respostas e não pode ser excluído.';
        ELSE
            -- Excluir o exercício
            DELETE FROM exercicios WHERE id_exercicio = v_id_exercicio;
            SET p_mensagem := 'Exercício excluído com sucesso.';
        END IF;
    END IF;
END $$

DELIMITER ;

SET @p_mensagem = '';
CALL excluir_exercicio ('O que é o MySQL', @p_mensagem);
SELECT @p_mensagem AS SAIDA;

SET @p_mensagem = '';
CALL excluir_exercicio ('Qual é a função da tag <html>?', @p_mensagem);
SELECT @p_mensagem AS SAIDA;

