DELIMITER $$

CREATE PROCEDURE incluir_exercicio(
    IN p_titulo_secao VARCHAR(100),
    IN p_pergunta TEXT,
    IN p_resposta_inicial TEXT,
    OUT p_mensagem VARCHAR(100)
)
BEGIN
    DECLARE v_id_secao INT;

    -- Buscar o ID da seção
    SELECT id_secao INTO v_id_secao FROM secoes WHERE titulo = p_titulo_secao;

    IF v_id_secao IS NULL THEN
        SET p_mensagem = 'Seção não encontrada.';
    ELSE
        -- Verificar se o exercício já existe na seção
        IF EXISTS (
            SELECT 1 FROM exercicios 
            WHERE id_secao = v_id_secao AND pergunta = p_pergunta
        ) THEN
            SET p_mensagem = 'Exercício já existe nesta seção.';
        ELSE
            -- Inserir o novo exercício
            INSERT INTO exercicios (id_secao, pergunta, resposta_inicial)
            VALUES (v_id_secao, p_pergunta, p_resposta_inicial);
            SET p_mensagem = 'Exercício incluído com sucesso.';
        END IF;
    END IF;
END $$

DELIMITER ;

select * from secoes;

SET @p_mensagem = '';
CALL incluir_exercicio ('Introdução ao MySQL', 'O que é o MySQL', 
'Sistema de gerenciamento de banco de dados relacional', @p_mensagem);
SELECT @p_mensagem AS SAIDA;

SET @p_mensagem = '';
CALL incluir_exercicio ('Introdução ao MySQL', 'O que é o MySQL', 
'Sistema de gerenciamento de banco de dados relacional', @p_mensagem);
SELECT @p_mensagem AS SAIDA;

SET @p_mensagem = '';
CALL incluir_exercicio ('Matemática avançada', 'Qual é o valor de X que satisfaz a equação 2X + 5 = 15?', 
'O valor de X é 5', @p_mensagem);
SELECT @p_mensagem AS SAIDA;


