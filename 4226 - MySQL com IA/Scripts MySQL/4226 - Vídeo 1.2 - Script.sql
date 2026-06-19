DELIMITER $$
CREATE PROCEDURE inserir_ou_atualizar_aluno(
    IN p_nome VARCHAR(100),
    IN p_email VARCHAR(100)
)
BEGIN
    DECLARE v_id_aluno INT;

    -- Verifica se o aluno já existe
    SELECT id_aluno INTO v_id_aluno FROM Alunos WHERE nome = p_nome;

    IF v_id_aluno IS NULL THEN
        -- Se o aluno não existe, insere um novo registro
        INSERT INTO Alunos (nome, email) VALUES (p_nome, p_email);
        SET @mensagem := 'Aluno inserido com sucesso!';
    ELSE
        -- Se o aluno existe, atualiza o email
        UPDATE Alunos SET email = p_email WHERE id_aluno = v_id_aluno;
        SET @mensagem := 'Email do aluno atualizado com sucesso!';
    END IF;
END $$
DELIMITER ;

CALL inserir_ou_atualizar_aluno ('João Alberto','jalberto@gmail.com');

SELECT * FROM alunos;

CALL inserir_ou_atualizar_aluno ('João Alberto','jalberto@hotmail.com');

SELECT * FROM alunos;

