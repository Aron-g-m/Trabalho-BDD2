from pathlib import Path

SCHEMA = "gaming_mental"
TABELA_ORIGEM = "respondentes_saude_mental"
ID = "id_player"

TEXTO = ["gender"]

INTEIRAS = [
    "age", "weekly_sessions", "years_gaming", "stress_level",
    "friends_gaming_count", "online_friends", "esports_interest",
    "headset_usage", "parental_supervision", "competitive_rank",
    "internet_quality",
]

CONTINUAS = [
    "income", "daily_gaming_hours", "sleep_hours", "caffeine_intake",
    "exercise_hours", "anxiety_score", "depression_score",
    "social_interaction_score", "relationship_satisfaction",
    "academic_performance", "work_productivity", "addiction_level",
    "multiplayer_ratio", "toxic_exposure", "violent_games_ratio",
    "mobile_gaming_ratio", "night_gaming_ratio", "weekend_gaming_hours",
    "streaming_hours", "microtransactions_spending", "loneliness_score",
    "aggression_score", "happiness_score", "bmi", "screen_time_total",
    "eye_strain_score", "back_pain_score",
]

BINARIAS = ["headset_usage"]  

ORDEM_ORIGINAL = [
    "age", "gender", "income", "daily_gaming_hours", "weekly_sessions",
    "years_gaming", "sleep_hours", "caffeine_intake", "exercise_hours",
    "stress_level", "anxiety_score", "depression_score",
    "social_interaction_score", "relationship_satisfaction",
    "academic_performance", "work_productivity", "addiction_level",
    "multiplayer_ratio", "toxic_exposure", "violent_games_ratio",
    "mobile_gaming_ratio", "night_gaming_ratio", "weekend_gaming_hours",
    "friends_gaming_count", "online_friends", "streaming_hours",
    "esports_interest", "headset_usage", "microtransactions_spending",
    "parental_supervision", "loneliness_score", "aggression_score",
    "happiness_score", "bmi", "screen_time_total", "eye_strain_score",
    "back_pain_score", "competitive_rank", "internet_quality",
]
assert sorted(ORDEM_ORIGINAL) == sorted(TEXTO + INTEIRAS + CONTINUAS), "listas inconsistentes"

COLS = ORDEM_ORIGINAL
ESCALAR = [c for c in COLS if c not in TEXTO + BINARIAS]
OUT = Path("models")
OUT.mkdir(exist_ok=True)


def j(itens, sep=",\n  "):
    return sep.join(itens)

def txt(c):
    return f"COALESCE(CAST({c} AS CHAR), '~')"


def imputar(c):
    if c in TEXTO:
        return f"COALESCE(NULLIF(TRIM(d.{c}), ''), 'Desconhecido') AS {c}"
    if c in INTEIRAS:
        return f"COALESCE(d.{c}, CAST(ROUND(m.m_{c}) AS SIGNED)) AS {c}"
    return f"COALESCE(d.{c}, m.m_{c}) AS {c}"


def nulo(c):
    if c in TEXTO:
        return f"CASE WHEN d.{c} IS NULL OR TRIM(d.{c}) = '' THEN 1 ELSE 0 END"
    return f"CASE WHEN d.{c} IS NULL THEN 1 ELSE 0 END"


NUMERICAS = [c for c in COLS if c not in TEXTO]

audits_faixas = [
    "accepted_range(column := age, min_v := 0, max_v := 120)",
    "accepted_range(column := stress_level, min_v := 1, max_v := 10)",
] + [
    f"accepted_range(column := {c}, min_v := 0, max_v := 10)"
    for c in ["anxiety_score", "depression_score", "addiction_level",
              "loneliness_score", "aggression_score", "happiness_score",
              "eye_strain_score", "back_pain_score"]
] + [
    f"accepted_range(column := {c}, min_v := 0, max_v := 1)"
    for c in ["multiplayer_ratio", "violent_games_ratio",
              "mobile_gaming_ratio", "night_gaming_ratio"]
]

limpo = f"""MODEL (
  name {SCHEMA}.gaming_limpo,
  kind FULL,
  dialect mysql,
  grain {ID},
  audits (
    number_of_rows(threshold := 1),
    unique_values(columns := ({ID})),
    not_null(columns := ({ID}, age, gender, income, daily_gaming_hours, sleep_hours)),
    {j(audits_faixas, ",\n    ")}
  )
);

WITH base AS (
  SELECT
    {ID},
    {j(COLS, ",\n    ")},
    MD5(CONCAT_WS('|', {j([txt(c) for c in COLS], ", ")})) AS h
  FROM {SCHEMA}.{TABELA_ORIGEM}
),
dedup AS (
  SELECT b.*
  FROM base AS b
  INNER JOIN (SELECT MIN({ID}) AS {ID} FROM base GROUP BY h) AS k
    ON b.{ID} = k.{ID}
),

m AS (
  SELECT
    {j([f"AVG({c}) AS m_{c}" for c in NUMERICAS])}
  FROM dedup
)
SELECT
  d.{ID},
  {j([imputar(c) for c in COLS])},
  ({" + ".join(nulo(c) for c in COLS)}) AS n_valores_imputados
FROM dedup AS d
CROSS JOIN m;
"""

def cte_q(c):
    return f"""q_{c} AS (
  SELECT
    MAX(CASE WHEN nt = 1 THEN v END) AS q1,
    MAX(CASE WHEN nt = 2 THEN v END) AS q2,
    MAX(CASE WHEN nt = 3 THEN v END) AS q3
  FROM (
    SELECT {c} AS v, NTILE(4) OVER (ORDER BY {c}) AS nt
    FROM {SCHEMA}.gaming_limpo
  ) AS t_{c}
)"""


def flag_outlier(c):
    iqr = f"(q_{c}.q3 - q_{c}.q1)"
    return (f"CASE WHEN b.{c} < q_{c}.q1 - 1.5 * {iqr} "
            f"OR b.{c} > q_{c}.q3 + 1.5 * {iqr} THEN 1 ELSE 0 END AS outlier_{c}")


categorias = """CASE WHEN b.age < 18 THEN 'menor_18'
       WHEN b.age < 30 THEN '18-29'
       WHEN b.age < 45 THEN '30-44'
       ELSE '45+' END AS faixa_etaria,
  CASE WHEN b.income <= q_income.q1 THEN 'baixa'
       WHEN b.income <= q_income.q2 THEN 'media_baixa'
       WHEN b.income <= q_income.q3 THEN 'media_alta'
       ELSE 'alta' END AS faixa_renda,
  CASE WHEN b.daily_gaming_hours < 2 THEN 'leve'
       WHEN b.daily_gaming_hours < 5 THEN 'moderado'
       ELSE 'intenso' END AS perfil_jogo,
  CASE WHEN b.sleep_hours < 6 THEN 'insuficiente'
       WHEN b.sleep_hours <= 9 THEN 'adequado'
       ELSE 'excessivo' END AS categoria_sono,
  CASE WHEN b.bmi < 18.5 THEN 'abaixo_do_peso'
       WHEN b.bmi < 25 THEN 'normal'
       WHEN b.bmi < 30 THEN 'sobrepeso'
       ELSE 'obesidade' END AS categoria_imc,
  CASE WHEN b.stress_level <= 3 THEN 'baixo'
       WHEN b.stress_level <= 7 THEN 'medio'
       ELSE 'alto' END AS categoria_estresse,
  CASE WHEN b.addiction_level < 3 THEN 'baixo'
       WHEN b.addiction_level < 6 THEN 'moderado'
       ELSE 'alto' END AS categoria_vicio"""

soma_outliers = " + ".join(f"outlier_{c}" for c in CONTINUAS)
joins = "\n  ".join(f"CROSS JOIN q_{c}" for c in CONTINUAS)

tratado = f"""MODEL (
  name {SCHEMA}.gaming_tratado,
  kind FULL,
  dialect mysql,
  grain {ID},
  audits (
    number_of_rows(threshold := 1),
    unique_values(columns := ({ID})),
    not_null(columns := ({ID}, faixa_etaria, faixa_renda, perfil_jogo))
  )
);

WITH {j([cte_q(c) for c in CONTINUAS], ",\n")},
marcado AS (
  SELECT
    b.{ID},
    {j(["b." + c for c in COLS], ",\n    ")},
    b.n_valores_imputados,
    {categorias},
    {j([flag_outlier(c) for c in CONTINUAS], ",\n    ")}
  FROM {SCHEMA}.gaming_limpo AS b
  {joins}
)
SELECT
  *,
  ({soma_outliers}) AS qtd_outliers
FROM marcado;
"""

estatisticas = f"""MODEL (
  name {SCHEMA}.gaming_estatisticas,
  kind FULL,
  dialect mysql,
  audits (number_of_rows(threshold := 0))
);

SELECT
  {j([f"MIN({c}) AS mn_{c},\n  MAX({c}) AS mx_{c}" for c in ESCALAR])}
FROM {SCHEMA}.gaming_tratado;
"""


def mm(c):
    return (f"ROUND((t.{c} - st.mn_{c}) / "
            f"NULLIF(st.mx_{c} - st.mn_{c}, 0), 4) AS {c}_mm")


escalado = f"""MODEL (
  name {SCHEMA}.gaming_escalado,
  kind VIEW,
  dialect mysql,
  grain {ID}
);

-- Min-max (0 a 1) das variáveis numéricas (exceto a binária headset_usage)
SELECT
  t.{ID},
  {j([mm(c) for c in ESCALAR])}
FROM {SCHEMA}.gaming_tratado AS t
CROSS JOIN {SCHEMA}.gaming_estatisticas AS st;
"""

(OUT / "gaming_estatisticas.sql").write_text(estatisticas, encoding="utf-8")
(OUT / "gaming_limpo.sql").write_text(limpo, encoding="utf-8")
(OUT / "gaming_tratado.sql").write_text(tratado, encoding="utf-8")
(OUT / "gaming_escalado.sql").write_text(escalado, encoding="utf-8")
print("Modelos gerados em", OUT.resolve())