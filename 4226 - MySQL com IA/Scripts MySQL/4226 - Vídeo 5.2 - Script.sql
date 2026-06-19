DROP PROCEDURE excluir_respostas_e_notas_aluno_curso;

DELIMITER $$

CREATE PROCEDURE excluir_respostas_e_notas_aluno_curso(
    IN p_nome_aluno VARCHAR(100),
    IN p_nome_curso VARCHAR(100),
    OUT p_mensagem VARCHAR(100)
)
BEGIN
    DECLARE v_id_aluno INT;
    DECLARE v_id_curso INT;

    -- Buscar o ID do aluno
    SELECT id_aluno INTO v_id_aluno FROM alunos WHERE nome = p_nome_aluno;

    IF v_id_aluno IS NULL THEN
        SET p_mensagem := 'Aluno não cadastrado.';
    ELSE
        -- Buscar o ID do curso
        SELECT id_curso INTO v_id_curso FROM cursos WHERE nome_curso = p_nome_curso;

        IF v_id_curso IS NULL THEN
            SET p_mensagem := 'Curso não cadastrado.';
        ELSE
            -- Verificar se o aluno está matriculado no curso
            IF NOT EXISTS (SELECT 1 FROM matriculas WHERE id_aluno = v_id_aluno AND id_curso = v_id_curso) THEN
                SET p_mensagem := 'Aluno não está matriculado neste curso.';
            ELSE
                -- Verificar se existem respostas sem notas
                IF EXISTS (
                    SELECT 1 FROM respostas r
                    WHERE r.id_aluno = v_id_aluno
                    AND r.id_exercicio IN (
                        SELECT e.id_exercicio FROM exercicios e
                        INNER JOIN secoes s ON e.id_secao = s.id_secao
                        WHERE s.id_curso = v_id_curso
                    )
                    AND NOT EXISTS (SELECT 1 FROM notas n WHERE n.id_resposta = r.id_resposta)
                ) THEN
                    SET p_mensagem := 'Existem respostas sem notas, exclusão não permitida.';
                ELSE
                    -- Excluir notas e respostas
                    DELETE n FROM notas n
                    INNER JOIN respostas r ON n.id_resposta = r.id_resposta
                    WHERE r.id_aluno = v_id_aluno
                    AND r.id_exercicio IN (
                        SELECT e.id_exercicio FROM exercicios e
                        INNER JOIN secoes s ON e.id_secao = s.id_secao
                        WHERE s.id_curso = v_id_curso
                    );

                    DELETE FROM respostas r
                    WHERE r.id_aluno = v_id_aluno
                    AND r.id_exercicio IN (
                        SELECT e.id_exercicio FROM exercicios e
                        INNER JOIN secoes s ON e.id_secao = s.id_secao
                        WHERE s.id_curso = v_id_curso
                    );
                    SET p_mensagem := 'Todas as respostas e notas do curso foram excluídas com sucesso.';
                END IF;
            END IF;
        END IF;
    END IF;
END $$

DELIMITER ;

SET @p_mensagem = '';
CALL excluir_respostas_e_notas_aluno_curso ('Carlos Machado', 'Banco de Dados com MySQL', @p_mensagem);
SELECT @p_mensagem AS SAIDA;

SET @p_mensagem = '';
CALL excluir_respostas_e_notas_aluno_curso ('Carlos Machado', 'Introdução à Programação', @p_mensagem);
SELECT @p_mensagem AS SAIDA;

SET @p_mensagem = '';
CALL excluir_respostas_e_notas_aluno_curso ('Ana Maria Souza', 'Introdução à Programação', @p_mensagem);
SELECT @p_mensagem AS SAIDA;

SET @p_mensagem = '';
CALL incluir_ou_alterar_resposta ('Ana Maria Souza', 'O que é lógica computacional?'
, 'É um conjunto de regras a serem seguidas pelo computador.', @p_mensagem);
SELECT @p_mensagem AS SAIDA;














