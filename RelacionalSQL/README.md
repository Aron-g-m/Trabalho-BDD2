# RelacionalSQL

Transformação do conjunto *Gaming and Mental Health* no MySQL com
[SQLMesh](https://sqlmesh.readthedocs.io). O resultado é gravado no próprio
banco de origem (`gaming_mental`), ao lado da tabela original, que nunca é alterada.

## Dados

Conjunto: *Gaming and Mental Health* (25.150 linhas e 39 colunas). Ele foi carregado
no MySQL em `gaming_mental.respondentes_saude_mental`, e o pipeline foi executado
sobre o conjunto completo. O arquivo completo não é versionado por causa do tamanho.
Para testar o pipeline há um recorte de 1.000 linhas em
`data/sample/gaming_amostra_1000.csv`.

- **Fonte do conjunto:** _preencher (nome, link e licença)_
- **Como carregar:** importe o CSV no MySQL Workbench (Table Data Import Wizard)
  para `gaming_mental.respondentes_saude_mental` e rode `sql/01_preparar_origem.sql`.

## Requisitos

- MySQL 8.0 ou superior (usa funções de janela)
- Python 3.10+ e as dependências de `requirements.txt`
- O CSV de origem importado para `gaming_mental.respondentes_saude_mental`
  (arquivo em `data/raw/`)

## Como executar (PowerShell)

```powershell
# 1) ambiente virtual (na raiz do repositório)
python -m venv .venv
.venv\Scripts\Activate.ps1
pip install -r RelacionalSQL\requirements.txt

# 2) no MySQL Workbench, rode uma vez: RelacionalSQL\sql\01_preparar_origem.sql

# 3) ajuste usuário/host/banco em RelacionalSQL\config.yaml e defina a senha
cd RelacionalSQL
$env:MYSQL_PASSWORD = 'sua_senha'

# 4) (opcional) regenerar os modelos a partir do script
python gerar_modelos.py

# 5) aplicar
sqlmesh plan
```

A senha nunca fica no repositório: o `config.yaml` lê a variável de ambiente
`MYSQL_PASSWORD` (veja `.env.example`).

## O que é criado em `gaming_mental`

| Objeto | Tipo | Conteúdo |
|---|---|---|
| `gaming_limpo` | tabela | duplicados removidos e valores ausentes tratados |
| `gaming_tratado` | tabela | colunas originais, categorias e marcação de outliers |
| `gaming_estatisticas` | tabela (1 linha) | mínimos e máximos usados no escalonamento |
| `gaming_escalado` | view | variáveis numéricas em min-max (0 a 1) |

As regras de cada etapa estão em [`../docs/dicionario_de_dados.md`](../docs/dicionario_de_dados.md).

## Organização

```
config.yaml        conexão (senha por variável de ambiente)
gerar_modelos.py   gera os arquivos de models/
models/            modelos SQLMesh
sql/               scripts SQL de preparo, executados uma vez no Workbench
data/raw/          CSV de origem
data/processed/    exportação opcional do resultado tratado
```

## Observações

- Use sempre `sqlmesh plan` (produção). Evite `plan dev`, que duplica os dados em
  schemas auxiliares.
- Os schemas `sqlmesh` e `sqlmesh__gaming_mental` são internos do SQLMesh: não apague à mão.
- Os modelos usam `virtual_environment_mode: dev_only`, o que grava as tabelas de
  produção direto no schema `gaming_mental`.
