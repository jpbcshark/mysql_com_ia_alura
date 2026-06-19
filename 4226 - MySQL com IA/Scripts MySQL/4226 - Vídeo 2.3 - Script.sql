DELIMITER $$

CREATE PROCEDURE atualizar_secao(
    IN p_nome_curso VARCHAR(100),
    IN p_titulo VARCHAR(100),
    IN p_descricao TEXT,
    IN p_numero_secao INT,
    OUT p_mensagem VARCHAR(100)
)
BEGIN
    DECLARE v_id_curso INT;

    -- Buscar o ID do curso
    SELECT id_curso INTO v_id_curso FROM Cursos WHERE nome_curso = p_nome_curso;
    
    IF v_id_curso IS NULL THEN
        SET p_mensagem = 'Curso não existente';
    ELSE
        -- Verificar se a seção já existe
        IF EXISTS (SELECT 1 FROM Secoes WHERE titulo = p_titulo AND id_curso = v_id_curso) THEN
            -- Atualizar a seção
            UPDATE Secoes
            SET descricao = p_descricao, numero_secao = p_numero_secao
            WHERE titulo = p_titulo AND id_curso = v_id_curso;
            SET p_mensagem = 'Seção alterada';
        ELSE
            -- Inserir uma nova seção
            INSERT INTO Secoes (id_curso, titulo, descricao, numero_secao)
            VALUES (v_id_curso, p_titulo, p_descricao, p_numero_secao);
            SET p_mensagem = 'Seção incluída';
        END IF;
    END IF;
END $$

DELIMITER ;

select * from cursos;
select * from secoes;
-- curso = 'Estatísticas para Machine Learm'
-- titulo = 'Matemática avançada'
-- descritor = 'Matemática associadas a estatísticas'
-- numero = 230

SET @p_mensagem = '';
CALL atualizar_secao ('Estatísticas para Machine Learm','Matemática avançada',
'Matemática associadas a estatísticas', 230, @p_mensagem);
SELECT @p_mensagem AS SAIDA;

SET @p_mensagem = '';
CALL atualizar_secao ('Estatísticas para Machine Learm','Regressão linear',
'Aprenderemos as definições sobre regressão', 231, @p_mensagem);
SELECT @p_mensagem AS SAIDA;

SET @p_mensagem = '';
CALL atualizar_secao ('Estatísticas para Machine','Regressão linear',
'Aprenderemos as definições sobre regressão', 231, @p_mensagem);
SELECT @p_mensagem AS SAIDA;

SELECT * FROM secoes;










