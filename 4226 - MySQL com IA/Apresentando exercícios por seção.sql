SELECT
	c.nome_curso,
    s.titulo AS nome_secao,
    e.pergunta
FROM
	exercicios e
INNER JOIN secoes s ON e.id_secao = s.id_secao
INNER JOIN cursos c ON s.id_curso = c.id_curso
WHERE
	c.nome_curso = 'Desenvolvimento Web com HTML e CSS';
    
    SELECT * from cursos;