import mysql.connector
from datetime import datetime

def matricular_aluno(p_nome_aluno, p_nome_curso, p_data_matricula, p_tipo_matricula):
    """
    Função para conectar ao banco de dados e chamar a procedure matricular_aluno.

    Args:
        p_nome_aluno (str): Nome do aluno a ser matriculado.
        p_nome_curso (str): Nome do curso.
        p_data_matricula (str): Data da matrícula no formato 'YYYY-MM-DD'.
        p_tipo_matricula (str): Tipo da matrícula.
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
    mycursor.execute(f"CALL matricular_aluno('{p_nome_aluno}', '{p_nome_curso}', '{p_data_matricula}', '{p_tipo_matricula}', @mensagem);")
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
    p_data_matricula = input("Digite a data da matrícula (YYYY-MM-DD): ")
    p_tipo_matricula = input("Digite o tipo de matrícula: ")

    # Chamando a função
    matricular_aluno(p_nome_aluno, p_nome_curso, p_data_matricula, p_tipo_matricula)