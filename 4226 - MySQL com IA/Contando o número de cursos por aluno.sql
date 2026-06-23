SELECT
	a.nome,
    m.data_matricula,
    COUNT(DISTINCT m.id_cursos) AS numero_de_cursos
FROM
	matriculas m
INNER JOIN alunos a ON m.id_aluno = a.id_aluno
WHERE
	m.data_matricula = '2023-08-01' -- substitua pela data desejada
GROUP BY
	a.nome, m.data_matricula
ORDER BY
	a.nome, m.data_matricula;