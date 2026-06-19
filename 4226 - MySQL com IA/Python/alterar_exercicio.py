import mysql.connector

def alterar_exercicio(p_pergunta, p_resposta_inicial):
    """
    Função para conectar ao banco de dados e chamar a procedure alterar_exercicio.

    Args:
        p_pergunta (str): Nova pergunta do exercício.
        p_resposta_inicial (str): Novo gabarito da resposta.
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
    mycursor.execute(f"CALL alterar_exercicio('{p_pergunta}', '{p_resposta_inicial}', @mensagem);")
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
    p_pergunta = input("Digite a nova pergunta do exercício: ")
    p_resposta_inicial = input("Digite o novo gabarito da resposta: ")

    # Chamando a função
    alterar_exercicio(p_pergunta, p_resposta_inicial)