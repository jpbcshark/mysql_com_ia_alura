import mysql.connector

def inserir_ou_atualizar_aluno(nome_aluno, email_aluno):
    """
    Função para conectar ao banco de dados e chamar a procedure.

    Args:
        nome_aluno (str): Nome do aluno.
        email_aluno (str): Email do aluno.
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
    mycursor.execute(f"CALL inserir_ou_atualizar_aluno('{nome_aluno}', '{email_aluno}', @mensagem);")
    mycursor.execute("SELECT @mensagem;")
    mensagem = mycursor.fetchone()[0]

    # Exibe a mensagem retornada pela procedure
    print(f"Resultado da operação: {mensagem}")

    # Fecha a conexão com o banco de dados
    mycursor.close()
    mydb.close()

if __name__ == "__main__":
    # Obtendo os dados do usuário
    nome_aluno = input("Digite o nome do aluno: ")
    email_aluno = input("Digite o email do aluno: ")

    # Chamando a função
    inserir_ou_atualizar_aluno(nome_aluno, email_aluno)