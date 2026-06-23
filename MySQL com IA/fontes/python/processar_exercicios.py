import xml.etree.ElementTree as ET
import mysql.connector
import logging
import os

# Configuração do logging
logging.basicConfig(filename='importacao.log', level=logging.INFO, format='%(asctime)s - %(levelname)s - %(message)s')

# Configurações do banco de dados (substitua pelos seus dados)
mydb = mysql.connector.connect(
  host="localhost",
  user="root",
  password="root",
  database="escolabb"
)
mycursor = mydb.cursor()

def inserir_ou_atualizar_exercicio(id_secao, pergunta, resposta_inicial):
    try:
        # Verificar se o exercício já existe
        sql = "SELECT id_exercicio FROM exercicios WHERE id_secao = %s AND pergunta = %s"
        val = (id_secao, pergunta)
        mycursor.execute(sql, val)
        result = mycursor.fetchone()

        if result:
            # Atualizar a resposta
            sql = "UPDATE exercicios SET resposta_inicial = %s WHERE id_secao = %s AND pergunta = %s"
            val = (resposta_inicial, id_secao, pergunta)
        else:
            # Inserir novo exercício
            sql = "INSERT INTO exercicios (id_secao, pergunta, resposta_inicial) VALUES (%s, %s, %s)"
            val = (id_secao, pergunta, resposta_inicial)
        mycursor.execute(sql, val)
        mydb.commit()
    except mysql.connector.Error as err:
        logging.error(f"Erro ao inserir/atualizar exercício: {err}")

# Caminho do diretório com os arquivos XML
diretorio = "C:/MySQL com IA/fontes/xml"

for arquivo in os.listdir(diretorio):
    if arquivo.endswith(".xml"):
        try:
            parser = ET.XMLParser(encoding='cp1252')
            tree = ET.parse(os.path.join(diretorio, arquivo), parser=parser)
            root = tree.getroot()

            for secao in root.findall('secao'):
                titulo_secao = secao.attrib['nome']

                # Buscar o ID da seção (assumindo que o título da seção é único)
                sql = "SELECT id_secao FROM secoes WHERE titulo = %s"
                val = (titulo_secao,)
                mycursor.execute(sql, val)
                result = mycursor.fetchone()
                if result:
                    id_secao = result[0]
                
                for exercicio in secao.findall('exercicio'):
                    pergunta = exercicio.find('pergunta').text
                    resposta_inicial = exercicio.find('resposta_inicial').text
                    inserir_ou_atualizar_exercicio(id_secao, pergunta, resposta_inicial)
        except ET.ParseError as e:
            logging.error(f"Erro ao analisar o arquivo {arquivo}: {e}")

mydb.close()