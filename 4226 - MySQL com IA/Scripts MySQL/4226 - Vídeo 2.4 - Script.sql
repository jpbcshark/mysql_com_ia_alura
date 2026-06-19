DELIMITER $$

CREATE PROCEDURE excluir_secao(
    IN p_titulo VARCHAR(100),
    OUT p_mensagem VARCHAR(100)
)
BEGIN
    DECLARE v_id_secao INT;

    -- Buscar o ID da seção
    SELECT id_secao INTO v_id_secao FROM secoes WHERE titulo = p_titulo;

    IF v_id_secao IS NULL THEN
        SET p_mensagem = 'Seção não encontrada.';
    ELSE
        -- Verificar se existem exercícios associados à seção
        IF EXISTS (SELECT 1 FROM exercicios WHERE id_secao = v_id_secao) THEN
            SET p_mensagem = 'Seção não pode ser excluída. Existem exercícios associados.';
        ELSE
            -- Excluir a seção
            DELETE FROM secoes WHERE id_secao = v_id_secao;
            SET p_mensagem = 'Seção excluída com sucesso.';
        END IF;
    END IF;
END $$

DELIMITER ;

SELECT * FROM secoes;

SET @p_mensagem = '';
CALL excluir_secao ('Regressão linear', @p_mensagem);
SELECT @p_mensagem AS SAIDA;

SET @p_mensagem = '';
CALL excluir_secao ('Regressão linear', @p_mensagem);
SELECT @p_mensagem AS SAIDA;

select * from exercicios;
SELECT * FROM secoes;

SET @p_mensagem = '';
CALL excluir_secao ('Estrutura HTML', @p_mensagem);
SELECT @p_mensagem AS SAIDA;






