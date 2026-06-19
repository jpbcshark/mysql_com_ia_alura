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
                WHERE id_aluno = v_id_aluno AND id_curso = v_id_curso AND data_matricula = p_data_matricula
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

select * from alunos;
select * from cursos;

SET @p_mensagem = '';
CALL matricular_aluno ('Laura Morais', 'Estatísticas para Machine Learm', '2023-08-01', 'Regular', @p_mensagem);
SELECT @p_mensagem AS SAIDA;

SET @p_mensagem = '';
CALL matricular_aluno ('Laura Morais', 'Estatísticas para Machine Learm', '2023-08-01', 'Regular', @p_mensagem);
SELECT @p_mensagem AS SAIDA;

SET @p_mensagem = '';
CALL matricular_aluno ('Pedro Barbosa', 'Estatísticas para Machine Learm', '2023-08-01', 'Regular', @p_mensagem);
SELECT @p_mensagem AS SAIDA;

SET @p_mensagem = '';
CALL matricular_aluno ('Laura Morais', 'Estatísticas para Machine', '2023-08-01', 'Regular', @p_mensagem);
SELECT @p_mensagem AS SAIDA;

SET @p_mensagem = '';
CALL matricular_aluno ('Laura', 'Estatísticas para Machine Learm', '2023-08-01', 'Regular', @p_mensagem);
SELECT @p_mensagem AS SAIDA;








