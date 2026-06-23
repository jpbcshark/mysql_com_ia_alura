import mysql.connector

def excluir_curso(p_nome_curso):
    """
    Função para conectar ao banco de dados e chamar a procedure excluir_curso.

    Args:
        p_nome_curso (str): Nome do curso a ser excluído.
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
    mycursor.execute(f"CALL excluir_curso('{p_nome_curso}', @mensagem);")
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
    # Obtendo o nome do curso a ser excluído
    p_nome_curso = input("Digite o nome do curso a ser excluído: ")

    # Executa a função
    excluir_curso(p_nome_curso)
