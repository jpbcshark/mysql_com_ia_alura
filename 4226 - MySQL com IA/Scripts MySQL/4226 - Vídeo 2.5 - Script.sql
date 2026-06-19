DROP PROCEDURE excluir_curso;

DELIMITER $$

CREATE PROCEDURE excluir_curso(
    IN p_nome_curso VARCHAR(100),
    OUT p_mensagem VARCHAR(100)
)
BEGIN
    DECLARE v_id_curso INT;

    -- Buscar o ID do curso
    SELECT id_curso INTO v_id_curso FROM cursos WHERE nome_curso = p_nome_curso;

    IF v_id_curso IS NULL THEN
        SET p_mensagem = 'Curso não encontrado.';
    ELSE
        -- Verificar se existem seções com exercícios
        IF EXISTS (
            SELECT 1 FROM secoes s
            INNER JOIN exercicios e ON s.id_secao = e.id_secao
            WHERE s.id_curso = v_id_curso
        ) THEN
            SET p_mensagem = 'Curso não pode ser excluído. Existem seções com exercícios.';
        -- Verificar se existem matrículas
        ELSEIF EXISTS (SELECT 1 FROM matriculas WHERE id_curso = v_id_curso) THEN
            SET p_mensagem = 'Curso não pode ser excluído. Existem alunos matriculados.';
        ELSE
            -- Excluir as seções e o curso
            DELETE FROM secoes WHERE id_curso = v_id_curso;
            DELETE FROM cursos WHERE id_curso = v_id_curso;
            SET p_mensagem = 'Curso excluído com sucesso.';
        END IF;
    END IF;
END $$

DELIMITER ;

SET @p_mensagem = '';
CALL excluir_curso ('Banco de Dados com MySQL', @p_mensagem);
SELECT @p_mensagem AS SAIDA;

SET @p_mensagem = '';
CALL excluir_curso ('Fundamentos de VB.NET', @p_mensagem);
SELECT @p_mensagem AS SAIDA;

select * from cursos











