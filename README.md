# Gaming and Mental Health: pipeline de dados

Projeto com dois bancos de dados sobre o mesmo conjunto de dados:

| Pasta | Banco | Estado |
|---|---|---|
| [`RelacionalSQL/`](RelacionalSQL) | MySQL, transformado com SQLMesh | pronto |
| [`DocumentalMongoDB/`](DocumentalMongoDB) | MongoDB | em andamento |

O dicionário de dados e as regras de transformação estão em
[`docs/dicionario_de_dados.md`](docs/dicionario_de_dados.md). A chave comum
entre os bancos é `id_player`.
