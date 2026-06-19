DROP PROCEDURE matricular_aluno

DELIMITER $$

CREATE PROCEDURE matricular_aluno(
    IN p_nome_aluno VARCHAR(100),
    IN p_nome_curso VARCHAR(100),
    IN p_data_matricula DATE,
    IN p_tipo_matricula VARCHAR(20),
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
            -- Verificar se a matrícula já existe
            IF EXISTS (
                SELECT 1 FROM matriculas 
                WHERE id_aluno = v_id_aluno AND id_curso = v_id_curso
            ) THEN
                SET p_mensagem = 'Matrícula já efetuada para esta data.';
            ELSE
                -- Inserir a matrícula
                INSERT INTO matriculas (id_curso, id_aluno, data_matricula, tipo_matricula)
                VALUES (v_id_curso, v_id_aluno, p_data_matricula, p_tipo_matricula);
                SET p_mensagem = 'Matrícula efetuada com sucesso.';
            END IF;
        END IF;
    END IF;
END $$

DELIMITER ;


DROP PROCEDURE excluir_matricula;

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
                WHERE id_aluno = v_id_aluno AND id_curso = v_id_curso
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
                WHERE id_aluno = v_id_aluno AND id_curso = v_id_curso;
                SET p_mensagem = 'Matrícula cancelada com sucesso.';
            END IF;
        END IF;
    END IF;
END $$

DELIMITER ;