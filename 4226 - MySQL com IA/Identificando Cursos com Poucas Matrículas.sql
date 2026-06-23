/*A consulta deve:

Listar cursos: Mostrar o nome de cada curso.
Contar matrículas: Indicar o número total de matrículas em cada curso.
Filtrar por data: Considerar apenas as matrículas de uma data específica.
Filtrar por quantidade: Mostrar apenas os cursos com menos que um determinado número de matrículas.
Ordenar resultados: Organizar os cursos pelo número de matrículas, do maior para o menor.
Consulta SQL
*/

SELECT
	c.nome_curso,
    COUNT(*) AS total_matriculas
FROM
	cursos c
INNER JOIN matriculas m ON c.id_curso = m.id_curso
WHERE
	m.data_matricula = '2023-08-01' -- substitua pela data desejada
GROUP BY
	c.nome_curso
HAVING
	COUNT(*) <= 10 -- substitua 10 pelo valor mínimo desejado
ORDER BY
	total_matriculas DESC;