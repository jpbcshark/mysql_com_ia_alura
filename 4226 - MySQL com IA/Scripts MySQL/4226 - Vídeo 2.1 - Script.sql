DROP PROCEDURE atualizar_curso_e_secao;
DELIMITER $$
CREATE PROCEDURE atualizar_curso_e_secao(
    IN p_nome_curso VARCHAR(100),
    IN p_tipo_curso VARCHAR(100),
    IN p_titulo VARCHAR(100),
    IN p_descricao TEXT,
    IN p_numero_secao INT,
    OUT p_mensagem VARCHAR(100)
)
BEGIN
    DECLARE v_id_curso INT;

    -- Verifica se o curso já existe
    SELECT id_curso INTO v_id_curso FROM cursos WHERE nome_curso = p_nome_curso;

    IF v_id_curso IS NULL THEN
        -- Curso não existe, insere um novo
        INSERT INTO cursos (nome_curso, tipo_curso) VALUES (p_nome_curso, p_tipo_curso);
        SET v_id_curso = LAST_INSERT_ID();
        SET p_mensagem = 'Incluído um curso e ';
    ELSE
        -- Curso existe, atualiza o tipo
        UPDATE cursos SET tipo_curso = p_tipo_curso WHERE id_curso = v_id_curso;
        SET p_mensagem = 'Alterado um curso e ';
    END IF;

    -- Verifica se a seção já existe para o curso
    SELECT COUNT(*) INTO @count FROM secoes WHERE titulo = p_titulo AND id_curso = v_id_curso;

    IF @count = 0 THEN
        -- Seção não existe, insere uma nova
        INSERT INTO secoes (id_curso, titulo, descricao, numero_secao) 
        VALUES (v_id_curso, p_titulo, p_descricao, p_numero_secao);
        SET p_mensagem = CONCAT(p_mensagem, 'incluido uma seção');
    ELSE
        -- Seção existe, atualiza
        UPDATE secoes SET titulo = p_titulo, descricao = p_descricao, numero_secao = p_numero_secao
        WHERE titulo = p_titulo AND id_curso = v_id_curso;
        SET p_mensagem = CONCAT(p_mensagem, 'alterado uma seção');
    END IF;
END $$
DELIMITER ;

SET @mensagem = '';
CALL atualizar_curso_e_secao ('Estatísticas para Machine Learm',
'IA','Matemática avançada','Fundamentos da matemática associadas a estatísticas',221,@mensagem);
SELECT @mensagem;

SELECT * FROM cursos;
SELECT * FROM secoes;

SET @mensagem = '';
CALL atualizar_curso_e_secao ('Estatísticas para Machine Learm',
'IA','Fundamentos do R','Iniciando com os primeiros programas em R',222,@mensagem);
SELECT @mensagem;

SET @mensagem = '';
CALL atualizar_curso_e_secao ('Estatísticas para Machine Learm',
'IA','Fundamentos do R','Iniciando com os primeiros programas em R',223,@mensagem);
SELECT @mensagem;



