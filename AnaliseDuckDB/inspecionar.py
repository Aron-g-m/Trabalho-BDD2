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