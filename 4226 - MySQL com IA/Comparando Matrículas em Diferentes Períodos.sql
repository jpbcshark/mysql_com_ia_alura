-- Entendendo a solicitação:
-- Você deseja comparar a quantidade de alunos matriculados em cada curso em duas datas específicas: 01 de janeiro de 2024 e 01 de agosto de 2023.
-- Para isso, vamos agrupar os dados por curso e data, e contar o número de matrículas em cada grupo.
-- Solução SQL:

SELECT
	c.nome_curso,
    SUM(CASE WHEN m.data_matricula = '2024-01-01' THEN 1 ELSE 0 END) AS matriculas_2024,
    SUM(CASE WHEN m.data_matricula = '2023-08-01' THEN 1 ELSE 0 END) AS matriculas_2023
FROM
	cursos c
INNER JOIN matriculas m ON c.id_curso = m.id_curso
WHERE
	m.data_matricula IN ('2024-01-01', '2023-08-01')
GROUP BY
	c.nome_curso;