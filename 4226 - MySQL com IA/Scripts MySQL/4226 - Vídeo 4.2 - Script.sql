DELIMITER $$

CREATE PROCEDURE alterar_exercicio(
    IN p_pergunta TEXT,
    IN p_resposta_inicial TEXT,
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
            SET p_mensagem := 'Exercício já tem respostas e não pode ser alterado.';
        ELSE
            -- Atualizar o exercício
            UPDATE exercicios
            SET resposta_inicial = p_resposta_inicial
            WHERE id_exercicio = v_id_exercicio;
            SET p_mensagem := 'Exercício alterado com sucesso.';
        END IF;
    END IF;
END $$

DELIMITER ;



SET @p_mensagem = '';
CALL alterar_exercicio ('O que é o MySQL', 
'Servidor de banco de dados para empresas', @p_mensagem);
SELECT @p_mensagem AS SAIDA;

SELECT * FROM respostas;
SELECT * FROM exercicios;

SET @p_mensagem = '';
CALL alterar_exercicio ('Qual é a função da tag <html>?', 
'Marca o inicio e fim de um documento HTML', @p_mensagem);
SELECT @p_mensagem AS SAIDA;









