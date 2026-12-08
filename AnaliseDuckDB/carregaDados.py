import os
from pathlib import Path
import duckdb
from dotenv import load_dotenv

Raiz = Path(__file__).resolve().parent.parent
load_dotenv(Raiz / "RelacionalSQL" /  ".env")

con = duckdb.connect(str(Path(__file__).parent / "analise.duckdb"))

# ===================== Tratados do MySQL ==========================

con.sql("INSTALL mysql; LOAD mysql;")
consql = con.sql(f"""
    ATTACH 'host = {os.getenv("MYSQL_HOST", "Localhost")}'
            user = {os.getenv("MYSQL_USER")}
            password = {os.getenv("MYSQL_PASSWORD")};
            database = {os.getenv("MYSQL_DATABASE")}'
    AS origem (TYPE mysql, READ_ONLY);
""")

SCHEMA = "gaming_mental.gaming_tratado"
tabelas = con.sql(f"""
    SELECT table_name FROM information_schema.tables
    WHERE table_catalog = 'origem' AND table_schema = '{SCHEMA}'
""").fetchall()

for (t,) in tabelas:
    con.sql(f"CREATE OR REPLACE TABLE rel_{t} AS SELECT * FROM origem.{SCHEMA}.{t}")

# ===================== Tratados do Mongo ==========================

pasta_mongo = Raiz / "DocumentalMongoDB"
for arquivo in pasta_mongo.glob("*.json"):
    con.sql(f"CREATE OR REPLACE TABLE doc_{arquivo.stem} AS SELECT * FROM read_json_auto('{arquivo.as_posix}')" )
for arquivo in pasta_mongo.glob("*.csv"):
    con.sql(f"CREATE OR REPLACE TABLE doc_{arquivo.stem} AS SELECT * FROM read_csv('{arquivo.as_posix}')" )

con.close()