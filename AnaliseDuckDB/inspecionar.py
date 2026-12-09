"""
================================ Inspecionar.py ================================ 

É um visualizador das tabelas no DuckDB, pois o próprio é um arquivo em binário, e não é possível abrir
diretamente. O script irá listar todas as tabelas e colunas do banco de dados, assim como a quantidade de linhas em cada tabela.

Primeiro se deve rodas o carregaDados para criar o banco de análise.duckdb, e depois rodar este script para inspecionar o banco de dados.
O script irá imprimir no console todas as tabelas e colunas do banco de dados
"""

from pathlib import Path
import duckdb

con = duckdb.connect(str(Path(__file__).parent / "analise.duckdb"), read_only=True)
for esquema, tabela in con.execute(
    "SELECT table_schema, table_name FROM information_schema.tables "
    "WHERE table_schema IN ('rel', 'doc') ORDER BY 1, 2"
).fetchall():
    n = con.execute(f'SELECT count(*) FROM {esquema}."{tabela}"').fetchone()[0] # type: ignore
    print(f"\n== {esquema}.{tabela} ({n} linhas)")
    for col, tipo, *_ in con.execute(f'DESCRIBE {esquema}."{tabela}"').fetchall():
        print(f"   {col}: {tipo}")