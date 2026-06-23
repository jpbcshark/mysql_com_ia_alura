import mysql.connector

def excluir_secao(p_titulo):
    """
    Função para conectar ao banco de dados e chamar a procedure excluir_secao.

    Args:
        p_titulo (str): Título da seção a ser excluída.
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
    mycursor.execute(f"CALL excluir_secao('{p_titulo}', @mensagem);")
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
    # Obtendo o título da seção a ser excluída
    p_titulo = input("Digite o título da seção a ser excluída: ")

    # Executa a função
    excluir_secao(p_titulo)

