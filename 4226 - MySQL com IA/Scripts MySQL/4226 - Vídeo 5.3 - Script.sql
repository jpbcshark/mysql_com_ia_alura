DELIMITER $$

CREATE PROCEDURE incluir_ou_alterar_nota(
    IN p_nome VARCHAR(100),
    IN p_pergunta TEXT,
    IN p_valor_nota DECIMAL(3,2),
    OUT p_mensagem VARCHAR(100)
)
BEGIN
    DECLARE v_id_aluno INT;
    DECLARE v_id_exercicio INT;
    DECLARE v_id_resposta INT;

    -- Buscar o ID do aluno
    SELECT id_aluno INTO v_id_aluno FROM alunos WHERE nome = p_nome;

    IF v_id_aluno IS NULL THEN
        SET p_mensagem := 'Aluno não cadastrado.';
    ELSE
        -- Buscar o ID do exercício
        SELECT id_exercicio INTO v_id_exercicio FROM exercicios WHERE pergunta = p_pergunta;

        IF v_id_exercicio IS NULL THEN
            SET p_mensagem := 'Exercício não cadastrado.';
        ELSE
            -- Verificar se o aluno respondeu ao exercício
            SELECT id_resposta INTO v_id_resposta FROM respostas WHERE id_aluno = v_id_aluno AND id_exercicio = v_id_exercicio;

            IF v_id_resposta IS NULL THEN
                SET p_mensagem := 'Aluno não possui respostas para esta pergunta.';
            ELSE
                -- Verificar se já existe uma nota e atualizar ou inserir
                IF EXISTS (SELECT 1 FROM notas WHERE id_resposta = v_id_resposta) THEN
                    UPDATE notas SET valor_nota = p_valor_nota WHERE id_resposta = v_id_resposta;
                    SET p_mensagem := 'Nota alterada com sucesso.';
                ELSE
                    INSERT INTO notas (id_resposta, valor_nota) VALUES (v_id_resposta, p_valor_nota);
                    SET p_mensagem := 'Nota incluída com sucesso.';
                END IF;
            END IF;
        END IF;
    END IF;
END $$

DELIMITER ;

SET @p_mensagem = '';
CALL incluir_ou_alterar_nota ('Ana Maria Souza', 'O que é lógica computacional?'
, 9, @p_mensagem);
SELECT @p_mensagem AS SAIDA;

CALL incluir_ou_alterar_nota ('Carlos Machado', 'O que é MySQL?'
, 9.2, @p_mensagem);
SELECT @p_mensagem AS SAIDA;

CALL incluir_ou_alterar_nota ('Carlos Machado', 'O que é lógica computacional?'
, 8.3, @p_mensagem);
SELECT @p_mensagem AS SAIDA;













