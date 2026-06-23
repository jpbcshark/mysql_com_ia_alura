SELECT
c.nome_curso,
s.titulo AS nome_secao
FROM
cursos c
INNER JOIN secoes s ON c.id_curso = s.id_curso
ORDER BY c.nome_curso, s.numero_secao;