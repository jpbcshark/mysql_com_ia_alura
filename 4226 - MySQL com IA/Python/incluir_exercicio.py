import mysql.connector

def incluir_exercicio(p_titulo_secao, p_pergunta, p_resposta_inicial):
    """
    Função para conectar ao banco de dados e chamar a procedure incluir_exercicio.

    Args:
        p_titulo_secao (str): Título da seção.
        p_pergunta (str): Pergunta do exercício.
        p_resposta_inicial (str): Gabarito da resposta.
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
    mycursor.execute(f"CALL incluir_exercicio('{p_titulo_secao}', '{p_pergunta}', '{p_resposta_inicial}', @mensagem);")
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
    p_titulo_secao = input("Digite o título da seção: ")
    p_pergunta = input("Digite a pergunta do exercício: ")
    p_resposta_inicial = input("Digite o gabarito da resposta: ")

    # Chamando a função
    incluir_exercicio(p_titulo_secao, p_pergunta, p_resposta_inicial)