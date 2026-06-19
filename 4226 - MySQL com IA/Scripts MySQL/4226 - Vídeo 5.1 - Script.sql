DELIMITER $$

CREATE PROCEDURE incluir_ou_alterar_resposta(
    IN p_nome_aluno VARCHAR(100),
    IN p_pergunta TEXT,
    IN p_resposta_aluno TEXT,
    OUT p_mensagem VARCHAR(100)
)
BEGIN
    DECLARE v_id_aluno INT;
    DECLARE v_id_exercicio INT;
    DECLARE v_id_secao INT;
    DECLARE v_id_curso INT;
    DECLARE v_id_resposta INT;

    -- Buscar o ID do aluno
    SELECT id_aluno INTO v_id_aluno FROM alunos WHERE nome = p_nome_aluno;

    IF v_id_aluno IS NULL THEN
        SET p_mensagem := 'Aluno não cadastrado.';
    ELSE
        -- Buscar o ID do exercício
        SELECT id_exercicio INTO v_id_exercicio FROM exercicios WHERE pergunta = p_pergunta;

        IF v_id_exercicio IS NULL THEN
            SET p_mensagem := 'Exercício não cadastrado.';
        ELSE
            -- Verificar se o aluno está matriculado no curso do exercício
            SELECT s.id_curso INTO v_id_curso FROM secoes s INNER JOIN exercicios e ON s.id_secao = e.id_secao WHERE e.id_exercicio = v_id_exercicio;
            IF NOT EXISTS (SELECT 1 FROM matriculas WHERE id_aluno = v_id_aluno AND id_curso = v_id_curso) THEN
                SET p_mensagem := 'Aluno não está matriculado neste curso.';
            ELSE
                -- Verificar se já existe uma resposta e se possui nota
                SELECT id_resposta INTO v_id_resposta FROM respostas WHERE id_aluno = v_id_aluno AND id_exercicio = v_id_exercicio;
                IF v_id_resposta IS NOT NULL AND EXISTS (SELECT 1 FROM notas WHERE id_resposta = v_id_resposta) THEN
                    SET p_mensagem := 'Exercício já possui nota, não pode ser alterado.';
                ELSE
                    -- Atualizar ou inserir a resposta
                    IF v_id_resposta IS NULL THEN
                        INSERT INTO respostas (id_aluno, id_exercicio, resposta_aluno)
                        VALUES (v_id_aluno, v_id_exercicio, p_resposta_aluno);
                        SET p_mensagem := 'Resposta do aluno incluída com sucesso.';
                    ELSE
                        UPDATE respostas SET resposta_aluno = p_resposta_aluno WHERE id_resposta = v_id_resposta;
                        SET p_mensagem := 'Resposta do aluno alterada com sucesso.';
                    END IF;
                END IF;
            END IF;
        END IF;
    END IF;
END $$

DELIMITER ;

SET @mensagem = '';
CALL inserir_ou_atualizar_aluno ('Carlos Machado','mmachado@gmail.com',@mensagem);
SELECT @mensagem;

SET @p_mensagem = '';
CALL matricular_aluno ('Carlos Machado', 'Banco de Dados com MySQL', '2023-08-01', 'Regular', @p_mensagem);
SELECT @p_mensagem AS SAIDA;

SET @p_mensagem = '';
CALL incluir_ou_alterar_resposta ('Carlos Machado', 'O que é MySQL?', 'É um banco de dados relacional', @p_mensagem);
SELECT @p_mensagem AS SAIDA;

SET @p_mensagem = '';
CALL incluir_ou_alterar_resposta ('Carlos Machado', 'O que é MySQL?', 'É uma linguagem de programação', @p_mensagem);
SELECT @p_mensagem AS SAIDA;

SET @p_mensagem = '';
CALL incluir_ou_alterar_resposta ('Ana Maria Souza', 'O que é lógica computacional?'
, 'É um conjunto de regras a serem seguidas pelo computador.', @p_mensagem);
SELECT @p_mensagem AS SAIDA;










