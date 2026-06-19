import mysql.connector

def atualizar_curso_e_secao(nome_curso, tipo_curso, titulo, descricao, numero_secao):
    """
    Função para conectar ao banco de dados e chamar a procedure.

    Args:
        nome_curso (str): Nome do curso.
        tipo_curso (str): Tipo do curso.
        titulo (str): Título da seção.
        descricao (str): Descrição da seção.
        numero_secao (int): Número da seção.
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
    mycursor.execute(f"CALL atualizar_curso_e_secao('{nome_curso}', '{tipo_curso}', '{titulo}', '{descricao}', {numero_secao}, @mensagem);")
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
    nome_curso = input("Digite o nome do curso: ")
    tipo_curso = input("Digite o tipo do curso: ")
    titulo = input("Digite o título da seção: ")
    descricao = input("Digite a descrição da seção: ")
    numero_secao = int(input("Digite o número da seção: "))

    # Chamando a função
    atualizar_curso_e_secao(nome_curso, tipo_curso, titulo, descricao, numero_secao)