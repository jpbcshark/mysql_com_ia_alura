import mysql.connector

def excluir_respostas_e_notas_aluno_curso(p_nome_aluno, p_nome_curso):
    """
    Função para conectar ao banco de dados e chamar a procedure excluir_respostas_e_notas_aluno_curso.

    Args:
        p_nome_aluno (str): Nome do aluno.
        p_nome_curso (str): Nome do curso.
    """

    # Dados de conexão (substitua pelos seus dados)
    mydb = mysql.connector.connect(
        host="localhost",
        user="root",
        password="root",
        database="escolabb"
    )

    mycursor = mydb.cursor()

    # Chama a procedure e captura a mensagem
    mycursor.execute(f"CALL excluir_respostas_e_notas_aluno_curso('{p_nome_aluno}', '{p_nome_curso}', @mensagem);")
    mycursor.execute("SELECT @mensagem;")
    mensagem = mycursor.fetchone()[0]

    # Confirma as alterações
    mydb.commit()

    # Exibe a mensagem retornada pela procedure
    print(f"Resultado da operação: {mensagem}")

    # Fecha a conexão com o banco de dados
    mycursor.close()
    mydb.close()

if __name__ == "__main__":
    # Obtendo os dados do usuário
    p_nome_aluno = input("Digite o nome do aluno: ")
    p_nome_curso = input("Digite o nome do curso: ")

    # Chamando a função
    excluir_respostas_e_notas_aluno_curso(p_nome_aluno, p_nome_curso)