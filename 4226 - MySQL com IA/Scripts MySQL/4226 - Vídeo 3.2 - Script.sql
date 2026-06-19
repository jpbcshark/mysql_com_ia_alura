DELIMITER $$

CREATE PROCEDURE excluir_matricula(
    IN p_nome_aluno VARCHAR(100),
    IN p_nome_curso VARCHAR(100),
    IN p_data_matricula DATE,
    OUT p_mensagem VARCHAR(100)
)
BEGIN
    DECLARE v_id_aluno INT;
    DECLARE v_id_curso INT;

    -- Buscar o ID do aluno
    SELECT id_aluno INTO v_id_aluno FROM alunos WHERE nome = p_nome_aluno;

    IF v_id_aluno IS NULL THEN
        SET p_mensagem = 'Aluno não cadastrado.';
    ELSE
        -- Buscar o ID do curso
        SELECT id_curso INTO v_id_curso FROM cursos WHERE nome_curso = p_nome_curso;

        IF v_id_curso IS NULL THEN
            SET p_mensagem = 'Curso não cadastrado.';
        ELSE
            -- Verificar se a matrícula existe
            IF NOT EXISTS (
                SELECT 1 FROM matriculas 
                WHERE id_aluno = v_id_aluno AND id_curso = v_id_curso AND data_matricula = p_data_matricula
            ) THEN
                SET p_mensagem = 'Matrícula não encontrada.';
            -- Verificar se o aluno respondeu algum exercício do curso
            ELSEIF EXISTS (
                SELECT 1 FROM respostas r
                INNER JOIN exercicios e ON r.id_exercicio = e.id_exercicio
                INNER JOIN secoes s ON e.id_secao = s.id_secao
                WHERE r.id_aluno = v_id_aluno AND s.id_curso = v_id_curso
            ) THEN
                SET p_mensagem = 'Aluno já respondeu exercícios neste curso.';
            ELSE
                -- Excluir a matrícula
                DELETE FROM matriculas
                WHERE id_aluno = v_id_aluno AND id_curso = v_id_curso AND data_matricula = p_data_matricula;
                SET p_mensagem = 'Matrícula cancelada com sucesso.';
            END IF;
        END IF;
    END IF;
END $$

DELIMITER ;

SET @p_mensagem = '';
CALL excluir_matricula ('Laura Morais', 'Estatísticas para Machine Learm', '2023-08-01', @p_mensagem);
SELECT @p_mensagem AS SAIDA;

select * from cursos;

SET @p_mensagem = '';
CALL excluir_matricula ('Laura Morais', 'Programação em Python', '2023-08-01', @p_mensagem);
SELECT @p_mensagem AS SAIDA;

SET @p_mensagem = '';
CALL excluir_matricula ('Laura Mora', 'Programação em Python', '2023-08-01', @p_mensagem);
SELECT @p_mensagem AS SAIDA;

SET @p_mensagem = '';
CALL excluir_matricula ('Laura Morais', 'Programação em ', '2023-08-01', @p_mensagem);
SELECT @p_mensagem AS SAIDA;

SET @p_mensagem = '';
CALL excluir_matricula ('Ana Maria Souza', 'Banco de Dados com MySQL', '2023-01-01', @p_mensagem);
SELECT @p_mensagem AS SAIDA;

select * from respostas;
select * from alunos ;
select * from matriculas;
select * from cursos;
