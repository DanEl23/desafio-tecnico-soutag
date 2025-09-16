import pandas as pd
from sqlalchemy import create_engine
import time

CSV_PATH = './data/netflix_titles.csv'
DB_USER = 'postgres'
DB_PASSWORD = 'mysecretpassword'
DB_HOST = 'localhost'
DB_PORT = '5432'
DB_NAME = 'postgres'
TABLE_NAME = 'raw_titles' 

def ingest_data():
    """
    Função para ler um CSV e ingeri-lo em uma tabela no PostgreSQL.
    A tabela é recriada a cada execução para garantir idempotência.
    """
    print("Iniciando a ingestão de dados...")

    try:
        engine = create_engine(f"postgresql://{DB_USER}:{DB_PASSWORD}@{DB_HOST}:{DB_PORT}/{DB_NAME}")
        print("Conexão com o PostgreSQL estabelecida com sucesso.")
        df = pd.read_csv(CSV_PATH)
        print(f"Arquivo CSV '{CSV_PATH}' lido. {len(df)} registros encontrados.")
        start_time = time.time()
        df.to_sql(TABLE_NAME, engine, if_exists='replace', index=False)
        end_time = time.time()

        print(f"Tabela '{TABLE_NAME}' criada e populada com sucesso.")
        print(f"Tempo de ingestão: {end_time - start_time:.2f} segundos.")

    except FileNotFoundError:
        print(f"Erro: O arquivo '{CSV_PATH}' não foi encontrado. Verifique o caminho.")
    except Exception as e:
        print(f"Ocorreu um erro durante a ingestão: {e}")

if __name__ == '__main__':
    ingest_data()