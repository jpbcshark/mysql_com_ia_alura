SELECT 
    a.nome AS nome_aluno, 
    c.nome_curso 
FROM 
    alunos a 
INNER JOIN matriculas m ON a.id_aluno = m.id_aluno 
INNER JOIN cursos c ON m.id_curso = c.id_curso 
WHERE 
    a.nome = 'João Paulo'; -- Substitua 'SeuNomeAqui' pelo nome do aluno
    
    SELECT * FROM alunos;
    
/*
Durante a aula, aprendemos a criar uma consulta SQL que permite identificar em quais cursos um aluno está matriculado.
 Essa consulta é utilizada no site do aluno para exibir o histórico acadêmico.
 O objetivo é listar o nome do aluno e os cursos em que ele está matriculado.
 Para isso, utilizamos as tabelas alunos, cursos e matriculas.
 */
