SELECT
	a.nome AS nome_aluno,
    c.nome_curso,
    e.pergunta,
    r.resposta_aluno
FROM
	alunos a
INNER JOIN matriculas m ON a.id_aluno = m.id_aluno
INNER JOIN cursos c ON m.id_curso = c.id_curso
INNER JOIN secoes s ON c.id_curso = s.id_curso
INNER JOIN exercicios e ON s.id_secao = e.id_secao
LEFT JOIN respostas r ON e.id_exercicio = r.id_exercicio AND a.id_aluno = r.id_aluno
WHERE
	a.nome = 'Ana Maria Souza' -- substitua pelo nome de aluno desejado
    AND c.nome_curso = 'Banco de dados com MYSQL' -- substitua pelo nome do curso desejado
ORDER BY c.nome_curso, e.id_exercicio;