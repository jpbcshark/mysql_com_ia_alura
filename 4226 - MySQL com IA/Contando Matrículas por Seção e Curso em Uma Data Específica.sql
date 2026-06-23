SELECT
	c.nome_curso,
	s.titulo AS nome_secao,
	COUNT(m.id_aluno) AS quantidade_matriculas
FROM
	cursos c
INNER JOIN secoes s ON c.id_curso = s.id_curso
INNER JOIN matriculas m ON s.id_curso = m.id_curso
WHERE
	m.data_matricula = '2023-08-01' -- substitua pela data desejada
GROUP BY
	c.nome_curso, s.titulo;
