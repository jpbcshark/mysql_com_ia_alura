import mysql.connector

def atualizar_secao(p_nome_curso, p_titulo, p_descricao, p_numero_secao):
    """
    Função para conectar ao banco de dados e chamar a procedure atualizar_secao.

    Args:
        p_nome_curso (str): Nome do curso.
        p_titulo (str): Título da seção.
        p_descricao (str): Descrição da seção.
        p_numero_secao (int): Número da seção.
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
    mycursor.execute(f"CALL atualizar_secao('{p_nome_curso}', '{p_titulo}', '{p_descricao}', {p_numero_secao}, @mensagem);")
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
    p_nome_curso = input("Digite o nome do curso: ")
    p_titulo = input("Digite o título da seção: ")
    p_descricao = input("Digite a descrição da seção: ")
    p_numero_secao = int(input("Digite o número da seção: "))

    # Chamando a função
    atualizar_secao(p_nome_curso, p_titulo, p_descricao, p_numero_secao)