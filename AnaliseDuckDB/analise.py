from pathlib import Path

import duckdb
import matplotlib.pyplot as plt
import numpy as np
import pandas as pd
from scipy import stats

pd.set_option('display.width', 200)
pd.set_option('display.max_columns', 50)

AQUI = Path(__file__).resolve().parent
DB = AQUI / "analise.duckdb"
GRAPHICS = AQUI / "graphics"
TABLES = AQUI / "resultados"
GRAPHICS.mkdir(exist_ok=True)
TABLES.mkdir(exist_ok=True)

con = duckdb.connect(str(DB), read_only=True)
jog = con.execute("SELECT * FROM rel.gaming_tratado").df()
print(f"Jogadores carregados: {len(jog)} linhas\n")

Variáveis = [
    "daily_gaming_hours", "sleep_hours", "addiction_level", "night_gaming_ratio",
    "toxic_exposure", "social_interaction_score", "loneliness_score",
    "anxiety_score", "depression_score", "happiness_score",
]

def salva(fig, name):
    fig.tight_layout()
    fig.savefig(GRAPHICS / f"{name}.png", dpi=150)
    plt.close(fig)

# ================ 1. Analise Descritiva (Media, moda, Mediana, etc) ================

descr = jog[Variáveis].agg(["count","mean", "median", "std", "min", "max"]).T.round(2)
descr.to_csv(TABLES / "analise_descritiva.csv")
print("===================================")
print("      Analise descritiva")
print("===================================")

# =============== 2. Correlação de Spearman =================

corr = jog[Variáveis].corr(method="spearman")
corr.round(3).to_csv(TABLES / "correlacao_spearman.csv")
print("===================================")
print("      Correlação de Spearman")
print("===================================")

fig, ax = plt.subplots(figsize=(9, 7))
im = ax.imshow(corr, cmap="coolwarm", vmin=-1, vmax=1)
ax.set_xticks(range(len(Variáveis)))
ax.set_xticklabels(Variáveis, rotation=45, ha="right")
ax.set_yticks(range(len(Variáveis)))
ax.set_yticklabels(Variáveis)
for i in range(len(Variáveis)):
    for j in range(len(Variáveis)):
        ax.text(j, i, f"{corr.iloc[i, j]:.2f}", ha="center", va="center", fontsize=7)
fig.colorbar(im, label="Correlação de Spearman")
ax.set_title("Matriz de Correlação entre hábitos de jogo e saúde mental")
salva(fig, "correlacao_spearman")

print("== 2. Correlação (Spearman) das horas de jogo com as demais variáveis ==")
print(corr["daily_gaming_hours"].drop("daily_gaming_hours").sort_values().round(3), "\n")

# =============== 3. Faixa de horas de jogo x saúde mental =================

cortes = [0, 2, 4, 6, 8, np.inf]
rotulos = ["0-2", "2-4", "4-6", "6-8", "8+"]
jog["faixa_horas"] = pd.cut(
    jog["daily_gaming_hours"], bins=cortes, labels=rotulos, include_lowest=True
)

resp = ["depression_score", "anxiety_score", "loneliness_score", "sleep_hours"]
por_faixa = jog.groupby("faixa_horas", observed=True)[resp].agg(["mean", "std", "count", "median"]).round(2)
por_faixa.to_csv(TABLES / "faixa_horas_saude_mental.csv")
print("==================================================")
print("      Faixa de horas de jogo x saúde mental")
print("==================================================")

medias = jog.groupby("faixa_horas", observed=True)[resp].mean()
fig, ax = plt.subplots(figsize=(8, 5))
for col, nome in [("depression_score", "Depressão"), ("anxiety_score", "Ansiedade"),
                  ("loneliness_score", "Solidão")]:
    ax.plot(medias.index.astype(str), medias[col], marker="o", label=nome)
ax.set_xlabel("Horas de jogo por dia")
ax.set_ylabel("Pontuação média")
ax.set_title("Pontuação média de saúde mental por faixa de horas de jogo")
ax.legend()
ax.grid(alpha=0.3)
salva(fig, "faixa_horas")

# =============== 4. Nível de vício x depressão (entre grupos) =================

base = jog.dropna(subset=["categoria_vicio", "depression_score"])
ordem = base.groupby("categoria_vicio")["depression_score"].mean().sort_values().index
grupos = [base.loc[base["categoria_vicio"] == g, "depression_score"] for g in ordem]

H, p = stats.kruskal(*grupos)
n, k = len(base), len(grupos)
epsilon2 = (H - k + 1) / (n - k) if H > k - 1 else 0

tab_vicio = base.groupby("categoria_vicio")["depression_score"].agg(["count", "mean", "std", "median"]).round(2)
tab_vicio.to_csv(TABLES / "vicio_depressao.csv")
print("==================================================")
print("      Nível de vício x depressão (entre grupos)")
print("==================================================")
print(tab_vicio, "\n")
print(f"Teste de Kruskal-Wallis: H = {H:.3f}, p = {p:.3f}, tamanho de efeito (epsilon²) = {epsilon2:.3f}\n")

fig, ax = plt.subplots(figsize=(8, 5))
ax.boxplot(grupos, showfliers=False)
ax.set_xticklabels(ordem)
ax.set_xlabel("Categoria de vício (menor ao pior em média)")
ax.set_ylabel("Pontuação de depressão")
ax.set_title("Depressão por categoria de vício")
salva(fig, "vicio_depressao")

# =============== 5. Regressão Linear =================

def regressao(df, y_col):
    cols = ["daily_gaming_hours", "age" , "sleep_hours"]
    x = pd.concat(
        [df[cols], pd.get_dummies(df["gender"], prefix="gen", drop_first=True,
dtype=float)],
        axis=1
    )
    d = pd.concat([x, df[y_col]], axis=1).dropna()
    z = (d - d.mean()) / d.std()
    y = z[y_col].to_numpy()
    Xz = z.drop(columns=y_col)
    beta, *_ = np.linalg.lstsq(Xz.to_numpy(), y, rcond=None)
    pred = Xz.to_numpy() @ beta
    r2 = 1 - ((y - pred) ** 2).sum() / ((y - y.mean()) ** 2).sum()
    return pd.Series(beta, index=Xz.columns), r2

linhas = []
for y_col in ["depression_score", "anxiety_score"]:
    for nome, df in [("todos os jogadores", jog), ("sem outliers", jog[jog["qtd_outliers"] == 0])]:
        beta, r2 = regressao(df, y_col)
        linhas.append({
            "resposta": y_col,
            "amostra": nome,
            "n": len(df),
            "beta_horas_jogo": round(beta["daily_gaming_hours"], 3),
            "beta_sono": round(beta["sleep_hours"], 3),
            "beta_idade": round(beta["age"], 3),
            "R2": round(r2, 3),
        })
reg = pd.DataFrame(linhas)
reg.to_csv(TABLES / "regressao_linear.csv", index=False)
print("==========================================================")
print("      Regressão Linear (Horas de jogo, sono e idade)")
print("==========================================================")
print(reg.to_string(index=False))
print("beta_horas_jogo = quanto a resposta muda (em desvios-padrão) para +1 desvio-padrão nas horas de jogo,\n"
      "mantendo idade, sono e gênero constantes.\n")

# =============== 6. Estudantes (complementar do MongoDB) =================
try:
    est = con.execute("SELECT * FROM doc.db_responses").df()
    por_estresse = est.groupby("Stress Level")[
        ["Sleep Duration (hrs)", "Screen Time (hrs/day)", "Physical Activity (hrs/week)"]
    ].agg(["count", "mean", "median"]).round(2)
    por_estresse.to_csv(TABLES / "06_estudantes_por_estresse.csv")
    print("== 6. Estudantes por nível de estresse ==")
    print(por_estresse, "\n")

    m = est.groupby("Stress Level")[["Sleep Duration (hrs)", "Screen Time (hrs/day)"]].mean()
    fig, ax = plt.subplots(figsize=(7, 5))
    m.plot(kind="bar", ax=ax)
    ax.set_xlabel("Nível de estresse")
    ax.set_ylabel("Horas (média)")
    ax.set_title("Estudantes: sono e tempo de tela por nível de estresse")
    ax.tick_params(axis="x", rotation=0)
    salva(fig, "estudantes_estresse")
except duckdb.Error as e:
    print("Seção 6 ignorada (tabela doc.db_responses indisponível):", e)

con.close()
print(f"Gráficos em: {GRAPHICS}\nTabelas em:  {TABLES}")