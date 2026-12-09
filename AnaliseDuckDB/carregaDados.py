import os
import re
from pathlib import Path

import duckdb
from dotenv import load_dotenv

AQUI = Path(__file__).resolve().parent
RAIZ = AQUI.parent
SQL_DIR = AQUI / "sql"

load_dotenv(RAIZ / "RelacionalSQL" / ".env")

# Schema (database do MySQL) onde o SQLMesh publica as tabelas tratadas
SCHEMA_ORIGEM = os.getenv("MYSQL_SCHEMA_TRATADO", "gaming_mental")

con = duckdb.connect(str(AQUI / "analise.duckdb"))

con.execute("CREATE SCHEMA IF NOT EXISTS rel")
con.execute("CREATE SCHEMA IF NOT EXISTS doc")
con.execute("CREATE SCHEMA IF NOT EXISTS analise")


def executar_sql(nome: str) -> None:
    """Executa um arquivo da pasta sql/ (ignora se estiver vazio)."""
    caminho = SQL_DIR / nome
    if not caminho.exists():
        return
    texto = caminho.read_text(encoding="utf-8").strip()
    if texto:
        con.execute(texto)
        print(f"[ok] {nome} executado")


# ===================== Tratados do MySQL (via SQLMesh) ==========================

con.execute("INSTALL mysql; LOAD mysql;")

# Atenção: formato chave=valor separado por espaços, sem ';' dentro da string
conexao = (
    f"host={os.getenv('MYSQL_HOST', 'localhost')} "
    f"port={os.getenv('MYSQL_PORT', '3306')} "
    f"user={os.getenv('MYSQL_USER')} "
    f"password={os.getenv('MYSQL_PASSWORD')} "
    f"database={os.getenv('MYSQL_DATABASE')}"
)
con.execute(f"ATTACH '{conexao}' AS origem (TYPE mysql, READ_ONLY)")

tabelas = con.execute(
    """
    SELECT table_schema, table_name
    FROM information_schema.tables
    WHERE table_catalog = 'origem' AND table_schema = ?
    """,
    [SCHEMA_ORIGEM],
).fetchall()

if not tabelas:
    # Ajuda a descobrir como o DuckDB está enxergando o MySQL
    print("Nenhuma tabela encontrada em", SCHEMA_ORIGEM, "- o que existe em 'origem':")
    for linha in con.execute(
        "SELECT table_schema, table_name FROM information_schema.tables "
        "WHERE table_catalog = 'origem' ORDER BY 1, 2"
    ).fetchall():
        print("  ", linha)
    raise SystemExit("Ajuste MYSQL_SCHEMA_TRATADO ou o database do .env.")

for esquema, tabela in tabelas:
    con.execute(
        f'CREATE OR REPLACE TABLE rel."{tabela}" AS '
        f'SELECT * FROM origem."{esquema}"."{tabela}"'
    )
    print(f"[ok] rel.{tabela}")

executar_sql("relacional.sql")

# ===================== Tratados do Mongo (JSON/CSV) ==========================

pasta_mongo = RAIZ / "DocumentalMongoDB"


def nome_seguro(stem: str) -> str:
    return re.sub(r"\W+", "_", stem).strip("_").lower()


nomes_csv = {nome_seguro(a.stem) for a in pasta_mongo.glob("*.csv")}

for arquivo in sorted(pasta_mongo.glob("*.json")):
    nome = nome_seguro(arquivo.stem)
    if nome in nomes_csv:
        nome += "_json"  # o CSV de mesmo nome mantém o nome original
    con.execute(
        f'CREATE OR REPLACE TABLE doc."{nome}" AS '
        f"SELECT * FROM read_json_auto('{arquivo.as_posix()}')"
    )
    print(f"[ok] doc.{nome}")

for arquivo in sorted(pasta_mongo.glob("*.csv")):
    nome = nome_seguro(arquivo.stem)
    con.execute(
        f'CREATE OR REPLACE TABLE doc."{nome}" AS '
        f"SELECT * FROM read_csv('{arquivo.as_posix()}')"
    )
    print(f"[ok] doc.{nome}")

executar_sql("documental.sql")

# ===================== Views para a análise ==========================

executar_sql("viewsAnalise.sql")

con.close()
print("Carga concluída.")