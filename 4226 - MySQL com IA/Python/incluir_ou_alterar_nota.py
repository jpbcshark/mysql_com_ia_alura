import mysql.connector

def incluir_ou_alterar_nota(p_nome, p_pergunta, p_valor_nota):
    """
    Função para conectar ao banco de dados e chamar a procedure incluir_ou_alterar_nota.

    Args:
        p_nome (str): Nome do aluno.
        p_pergunta (str): Pergunta do exercício.
        p_valor_nota (float): Valor da nota.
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
    mycursor.execute(f"CALL incluir_ou_alterar_nota('{p_nome}', '{p_pergunta}', {p_valor_nota}, @mensagem);")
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
    p_nome = input("Digite o nome do aluno: ")
    p_pergunta = input("Digite a pergunta do exercício: ")
    p_valor_nota = float(input("Digite o valor da nota: "))

    # Chamando a função
    incluir_ou_alterar_nota(p_nome, p_pergunta, p_valor_nota)