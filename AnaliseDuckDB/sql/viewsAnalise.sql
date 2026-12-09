-- ---------- Jogadores ----------

CREATE OR REPLACE VIEW analise.jogadores_por_perfil AS
SELECT
    perfil_jogo,
    count(*)                 AS n,
    avg(daily_gaming_hours)  AS horas_jogo_media,
    avg(sleep_hours)         AS sono_medio,
    avg(stress_level)        AS estresse_medio,
    avg(anxiety_score)       AS ansiedade_media,
    avg(depression_score)    AS depressao_media,
    avg(happiness_score)     AS felicidade_media,
    avg(addiction_level)     AS vicio_medio
FROM analise.jogadores
GROUP BY perfil_jogo
ORDER BY perfil_jogo;

CREATE OR REPLACE VIEW analise.jogadores_por_categoria_vicio AS
SELECT
    categoria_vicio,
    count(*)                 AS n,
    avg(daily_gaming_hours)  AS horas_jogo_media,
    avg(sleep_hours)         AS sono_medio,
    avg(anxiety_score)       AS ansiedade_media,
    avg(depression_score)    AS depressao_media,
    avg(loneliness_score)    AS solidao_media,
    avg(academic_performance) AS desempenho_medio
FROM analise.jogadores
GROUP BY categoria_vicio
ORDER BY categoria_vicio;

-- Correlação entre horas diárias de jogo e outras variáveis
CREATE OR REPLACE VIEW analise.correlacao_horas_jogo AS
SELECT 'sleep_hours' AS variavel, corr(daily_gaming_hours, sleep_hours) AS correlacao FROM analise.jogadores
UNION ALL SELECT 'stress_level', corr(daily_gaming_hours, stress_level) FROM analise.jogadores
UNION ALL SELECT 'anxiety_score', corr(daily_gaming_hours, anxiety_score) FROM analise.jogadores
UNION ALL SELECT 'depression_score', corr(daily_gaming_hours, depression_score) FROM analise.jogadores
UNION ALL SELECT 'loneliness_score', corr(daily_gaming_hours, loneliness_score) FROM analise.jogadores
UNION ALL SELECT 'happiness_score', corr(daily_gaming_hours, happiness_score) FROM analise.jogadores
UNION ALL SELECT 'social_interaction_score', corr(daily_gaming_hours, social_interaction_score) FROM analise.jogadores
UNION ALL SELECT 'academic_performance', corr(daily_gaming_hours, academic_performance) FROM analise.jogadores
UNION ALL SELECT 'addiction_level', corr(daily_gaming_hours, addiction_level) FROM analise.jogadores;

-- ---------- Estudantes ----------

CREATE OR REPLACE VIEW analise.estudantes_por_estresse AS
SELECT
    nivel_estresse,
    count(*)                                AS n,
    avg(horas_sono)                         AS sono_medio,
    avg(horas_tela_dia)                     AS tela_media,
    avg(horas_atividade_semana)             AS atividade_media,
    avg(CAST(ansioso_antes_provas AS INT))  AS proporcao_ansiosos
FROM analise.estudantes
GROUP BY nivel_estresse
ORDER BY nivel_estresse;

-- ---------- Comparação entre duas populações ----------

CREATE OR REPLACE VIEW analise.comparacao_genero AS
SELECT 'jogadores' AS populacao, gender AS genero, count(*) AS n,
       avg(age) AS idade_media, avg(sleep_hours) AS sono_medio,
       avg(screen_time_total) AS tela_media, avg(exercise_hours) AS atividade_media
FROM analise.jogadores
GROUP BY gender
UNION ALL
SELECT 'estudantes', genero, count(*),
       avg(idade), avg(horas_sono), avg(horas_tela_dia), avg(horas_atividade_semana)
FROM analise.estudantes
GROUP BY genero;

CREATE OR REPLACE VIEW analise.comparacao_faixa_etaria AS
WITH base AS (
    SELECT 'jogadores' AS populacao, age AS idade, sleep_hours AS sono,
           screen_time_total AS tela, exercise_hours AS atividade
    FROM analise.jogadores
    UNION ALL
    SELECT 'estudantes', idade, horas_sono, horas_tela_dia, horas_atividade_semana
    FROM analise.estudantes
)
SELECT
    populacao,
    CASE WHEN idade < 18 THEN '<18'
         WHEN idade <= 24 THEN '18-24'
         WHEN idade <= 34 THEN '25-34'
         ELSE '35+' END AS faixa_etaria,
    count(*)       AS n,
    avg(sono)      AS sono_medio,
    avg(tela)      AS tela_media,
    avg(atividade) AS atividade_media
FROM base
GROUP BY ALL;