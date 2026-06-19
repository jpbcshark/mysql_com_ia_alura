DROP PROCEDURE inserir_ou_atualizar_aluno;

DELIMITER $$
CREATE PROCEDURE inserir_ou_atualizar_aluno(
    IN p_nome VARCHAR(100),
    IN p_email VARCHAR(100),
    OUT p_mensagem VARCHAR(100)
)
BEGIN
    DECLARE v_id_aluno INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SET p_mensagem := 'Erro na manipulação da tabela';
    END;

    START TRANSACTION;

    -- Verifica se o aluno já existe
    SELECT id_aluno INTO v_id_aluno FROM Alunos WHERE nome = p_nome;

    IF v_id_aluno IS NULL THEN
        -- Se o aluno não existe, insere um novo registro
        INSERT INTO Alunos (nome, email) VALUES (p_nome, p_email);
        SET p_mensagem := 'Aluno inserido com sucesso!';
    ELSE
        -- Se o aluno existe, atualiza o email
        UPDATE Alunos SET email = p_email WHERE id_aluno = v_id_aluno;
        SET p_mensagem := 'Aluno atualizado com sucesso!';
    END IF;

    COMMIT;
END $$
DELIMITER ;

SET @mensagem = '';
CALL inserir_ou_atualizar_aluno ('Pedro Barbosa','pbarbosa@gmail.com',@mensagem);
SELECT @mensagem;

SET @mensagem = '';
CALL inserir_ou_atualizar_aluno ('Pedro Barbosa','pbarbosa@gmail.com',@mensagem);
SELECT @mensagem;


