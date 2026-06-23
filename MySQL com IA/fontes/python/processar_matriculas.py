import json
import os
import mysql.connector

# Configurações do banco de dados (substitua pelos seus valores)
mydb = mysql.connector.connect(
  host="localhost",
  user="root",
  password="root",
  database="escolabb"
)

mycursor = mydb.cursor()

def inserir_ou_atualizar_matricula(aluno_id, curso_id, data_matricula, tipo_matricula):
  # Verificar se a matrícula já existe
  sql = "SELECT * FROM matriculas WHERE id_aluno = %s AND id_curso = %s AND data_matricula = %s"
  val = (aluno_id, curso_id, data_matricula)
  mycursor.execute(sql, val)
  myresult = mycursor.fetchone()

  if myresult:
    # Atualizar o tipo de matrícula
    sql = "UPDATE matriculas SET tipo_matricula = %s WHERE id_aluno = %s AND id_curso = %s AND data_matricula = %s"
    val = (tipo_matricula, aluno_id, curso_id, data_matricula)
    mycursor.execute(sql, val)
  else:
    # Inserir nova matrícula
    sql = "INSERT INTO matriculas (id_aluno, id_curso, data_matricula, tipo_matricula) VALUES (%s, %s, %s, %s)"
    val = (aluno_id, curso_id, data_matricula, tipo_matricula)
    mycursor.execute(sql, val)

  mydb.commit()

# Caminho do diretório com os arquivos JSON
diretorio = "C:\\MySQL com IA\\fontes\\json"

for arquivo in os.listdir(diretorio):
  if arquivo.endswith(".json"):
    with open(os.path.join(diretorio, arquivo), 'r') as f:
      data = json.load(f)

      # Buscar o ID do aluno
      sql = "SELECT id_aluno FROM alunos WHERE nome = %s"
      val = (data['nome'],)
      mycursor.execute(sql, val)
      result = mycursor.fetchone()
      if result:
        aluno_id = result[0]
      else:
        # Tratar o caso onde o aluno não existe (criar um novo aluno?)
        print(f"Aluno {data['nome']} não encontrado.")
        continue

      # Buscar o ID do curso
      for matricula in data['matricula']:
        curso = matricula['curso']
        sql = "SELECT id_curso FROM cursos WHERE nome_curso = %s"
        val = (curso,)
        mycursor.execute(sql, val)
        result = mycursor.fetchone()
        if result:
          curso_id = result[0]
        else:
          # Tratar o caso onde o curso não existe (criar um novo curso?)
          print(f"Curso {curso} não encontrado.")
          continue

        # Inserir ou atualizar a matrícula
        inserir_ou_atualizar_matricula(aluno_id, curso_id, matricula['data_matricula'], matricula['tipo'])

mydb.close()