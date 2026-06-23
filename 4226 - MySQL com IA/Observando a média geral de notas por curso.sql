SELECT 
    c.nome_curso,
    COUNT(n.valor_nota) AS numero_exercicios_com_nota,
    AVG(n.valor_nota) AS CR
FROM 
    cursos c
INNER JOIN secoes s ON c.id_curso = s.id_curso
INNER JOIN exercicios e ON s.id_secao = e.id_secao
INNER JOIN respostas r ON e.id_exercicio = r.id_exercicio
INNER JOIN notas n ON r.id_resposta = n.id_resposta
GROUP BY 
    c.nome_curso
ORDER BY 
AVG(n.valor_nota) DESC;
    
    -- Cálculo do Coeficiente de Rendimento (CR) por curso