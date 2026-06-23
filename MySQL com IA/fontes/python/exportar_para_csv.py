import pandas as pd
from sqlalchemy import create_engine

# Configuração de conexão com o banco de dados usando SQLAlchemy
engine = create_engine('mysql+mysqlconnector://root:root@localhost/EscolaBB')

# Consulta SQL
query = """
SELECT 
    a.nome, 
    c.nome_curso, 
    e.pergunta AS questao_exercicio, 
    r.resposta_aluno AS resposta_aluno, 
    n.valor_nota AS nota_exercicio 
FROM 
    Alunos a 
INNER JOIN Matriculas m ON a.id_aluno = m.id_aluno 
INNER JOIN Cursos c ON m.id_curso = c.id_curso 
INNER JOIN Secoes s ON c.id_curso = s.id_curso 
INNER JOIN Exercicios e ON s.id_secao = e.id_secao 
LEFT JOIN Respostas r ON a.id_aluno = r.id_aluno AND e.id_exercicio = r.id_exercicio 
LEFT JOIN Notas n ON r.id_resposta = n.id_resposta 
WHERE 
    a.nome = 'Ana Maria Souza' 
    AND c.nome_curso = 'Banco de Dados com MySQL' 
ORDER BY 
    e.pergunta;
"""

# Executando a consulta e exportando o resultado para CSV
df = pd.read_sql(query, engine)
df.to_csv('C:\\MySQL com IA\\relatorio_notas_aluno.csv', index=False, sep=';')

# Fechando a engine
engine.dispose()