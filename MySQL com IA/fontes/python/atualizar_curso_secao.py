import mysql.connector

def atualizar_curso_secao(nome, tipo, titulo, descricao, numero):
    mydb = mysql.connector.connect(
        host="localhost",
        user="root",
        password="sua_senha",
        database="escolabb"
    )
    cursor = mydb.cursor()

    cursor.execute(f"CALL atualizar_curso_secao('{nome}', '{tipo}', '{titulo}', '{descricao}', {numero}, @mensagem);")
    cursor.execute("SELECT @mensagem;")
    mensagem = cursor.fetchone()[0]
    print(f"Resultado da operação: {mensagem}")
    cursor.close()
    mydb.close()

if __name__ == "__main__":
    nome = input("Digite o nome do curso: ")
    tipo = input("Digite o tipo do curso: ")
    titulo = input("Digite o título da seção: ")
    descricao = input("Digite a descrição da seção: ")
    numero = int(input("Digite o número da seção: "))
    atualizar_curso_secao(nome, tipo, titulo, descricao, numero)