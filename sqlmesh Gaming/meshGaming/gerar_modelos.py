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

def imputar(c):
    if c in TEXTO:
        return f"COALESCE(NULLIF(TRIM({c}), ''), 'Desconhecido') AS {c}"
    if c in INTEIRAS:
        return f"COALESCE({c}, CAST(ROUND(AVG({c}) OVER ()) AS SIGNED)) AS {c}"
    return f"COALESCE({c}, AVG({c}) OVER ()) AS {c}"


def nulo(c):
    if c in TEXTO:
        return f"CASE WHEN {c} IS NULL OR TRIM({c}) = '' THEN 1 ELSE 0 END"
    return f"CASE WHEN {c} IS NULL THEN 1 ELSE 0 END"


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

-- 1) Duplicados: linhas idênticas em TODAS as colunas (mantém a de menor id)
WITH dedup AS (
  SELECT
    {ID},
    {j(COLS, ",\n    ")},
    ROW_NUMBER() OVER (
      PARTITION BY {j(COLS, ",\n        ")}
      ORDER BY {ID}
    ) AS rn
  FROM {SCHEMA}.{TABELA_ORIGEM}
)
-- 2) Ausentes: texto -> 'Desconhecido'; números -> média (inteiros arredondados)
SELECT
  {ID},
  {j([imputar(c) for c in COLS])},
  ({" + ".join(nulo(c) for c in COLS)}) AS n_valores_imputados
FROM dedup
WHERE rn = 1;
"""

quartis_renda = "nt_income"
nt_cols = [f"NTILE(4) OVER (ORDER BY {c}) AS nt_{c}" for c in CONTINUAS]
q_cols = []
for c in CONTINUAS:
    q_cols.append(f"MAX(CASE WHEN nt_{c} = 1 THEN {c} END) AS q1_{c}")
    q_cols.append(f"MAX(CASE WHEN nt_{c} = 3 THEN {c} END) AS q3_{c}")


def flag_outlier(c):
    iqr = f"(q.q3_{c} - q.q1_{c})"
    return (f"CASE WHEN b.{c} < q.q1_{c} - 1.5 * {iqr} "
            f"OR b.{c} > q.q3_{c} + 1.5 * {iqr} THEN 1 ELSE 0 END AS outlier_{c}")


categorias = """CASE WHEN b.age < 18 THEN 'menor_18'
       WHEN b.age < 30 THEN '18-29'
       WHEN b.age < 45 THEN '30-44'
       ELSE '45+' END AS faixa_etaria,
  CASE b.nt_income WHEN 1 THEN 'baixa' WHEN 2 THEN 'media_baixa'
                   WHEN 3 THEN 'media_alta' ELSE 'alta' END AS faixa_renda,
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
flags = [flag_outlier(c) for c in CONTINUAS]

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

-- Quartis aproximados por NTILE (MySQL não tem PERCENTILE_CONT):
-- Q1 = maior valor do 1º quartil; Q3 = maior valor do 3º quartil.
WITH base AS (
  SELECT
    {ID},
    {j(COLS, ",\n    ")},
    n_valores_imputados,
    {j(nt_cols, ",\n    ")}
  FROM {SCHEMA}.gaming_limpo
),
q AS (
  SELECT
    {j(q_cols, ",\n    ")}
  FROM base
),
marcado AS (
  SELECT
    b.{ID},
    {j(["b." + c for c in COLS], ",\n    ")},
    b.n_valores_imputados,
    {categorias},
    {j(flags, ",\n    ")}
  FROM base AS b
  CROSS JOIN q
)
SELECT
  *,
  ({soma_outliers}) AS qtd_outliers
FROM marcado;
"""

def mm(c):
    return (f"ROUND(({c} - MIN({c}) OVER ()) / "
            f"NULLIF(MAX({c}) OVER () - MIN({c}) OVER (), 0), 4) AS {c}_mm")


escalado = f"""MODEL (
  name {SCHEMA}.gaming_escalado,
  kind FULL,
  dialect mysql,
  grain {ID},
  audits (
    number_of_rows(threshold := 1),
    unique_values(columns := ({ID}))
  )
);

-- Min-max (0 a 1) das variáveis numéricas (exceto a binária headset_usage)
SELECT
  {ID},
  {j([mm(c) for c in ESCALAR])}
FROM {SCHEMA}.gaming_tratado;
"""

(OUT / "gaming_limpo.sql").write_text(limpo, encoding="utf-8")
(OUT / "gaming_tratado.sql").write_text(tratado, encoding="utf-8")
(OUT / "gaming_escalado.sql").write_text(escalado, encoding="utf-8")
print("Modelos gerados em", OUT.resolve())
