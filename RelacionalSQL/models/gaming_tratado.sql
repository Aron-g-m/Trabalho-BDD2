MODEL (
  name gaming_mental.gaming_tratado,
  kind FULL,
  dialect mysql,
  grain id_player,
  audits (
    number_of_rows(threshold := 1),
    unique_values(columns := (id_player)),
    not_null(columns := (id_player, faixa_etaria, faixa_renda, perfil_jogo))
  )
);

WITH q_income AS (
  SELECT
    MAX(CASE WHEN nt = 1 THEN v END) AS q1,
    MAX(CASE WHEN nt = 2 THEN v END) AS q2,
    MAX(CASE WHEN nt = 3 THEN v END) AS q3
  FROM (
    SELECT income AS v, NTILE(4) OVER (ORDER BY income) AS nt
    FROM gaming_mental.gaming_limpo
  ) AS t_income
),
q_daily_gaming_hours AS (
  SELECT
    MAX(CASE WHEN nt = 1 THEN v END) AS q1,
    MAX(CASE WHEN nt = 2 THEN v END) AS q2,
    MAX(CASE WHEN nt = 3 THEN v END) AS q3
  FROM (
    SELECT daily_gaming_hours AS v, NTILE(4) OVER (ORDER BY daily_gaming_hours) AS nt
    FROM gaming_mental.gaming_limpo
  ) AS t_daily_gaming_hours
),
q_sleep_hours AS (
  SELECT
    MAX(CASE WHEN nt = 1 THEN v END) AS q1,
    MAX(CASE WHEN nt = 2 THEN v END) AS q2,
    MAX(CASE WHEN nt = 3 THEN v END) AS q3
  FROM (
    SELECT sleep_hours AS v, NTILE(4) OVER (ORDER BY sleep_hours) AS nt
    FROM gaming_mental.gaming_limpo
  ) AS t_sleep_hours
),
q_caffeine_intake AS (
  SELECT
    MAX(CASE WHEN nt = 1 THEN v END) AS q1,
    MAX(CASE WHEN nt = 2 THEN v END) AS q2,
    MAX(CASE WHEN nt = 3 THEN v END) AS q3
  FROM (
    SELECT caffeine_intake AS v, NTILE(4) OVER (ORDER BY caffeine_intake) AS nt
    FROM gaming_mental.gaming_limpo
  ) AS t_caffeine_intake
),
q_exercise_hours AS (
  SELECT
    MAX(CASE WHEN nt = 1 THEN v END) AS q1,
    MAX(CASE WHEN nt = 2 THEN v END) AS q2,
    MAX(CASE WHEN nt = 3 THEN v END) AS q3
  FROM (
    SELECT exercise_hours AS v, NTILE(4) OVER (ORDER BY exercise_hours) AS nt
    FROM gaming_mental.gaming_limpo
  ) AS t_exercise_hours
),
q_anxiety_score AS (
  SELECT
    MAX(CASE WHEN nt = 1 THEN v END) AS q1,
    MAX(CASE WHEN nt = 2 THEN v END) AS q2,
    MAX(CASE WHEN nt = 3 THEN v END) AS q3
  FROM (
    SELECT anxiety_score AS v, NTILE(4) OVER (ORDER BY anxiety_score) AS nt
    FROM gaming_mental.gaming_limpo
  ) AS t_anxiety_score
),
q_depression_score AS (
  SELECT
    MAX(CASE WHEN nt = 1 THEN v END) AS q1,
    MAX(CASE WHEN nt = 2 THEN v END) AS q2,
    MAX(CASE WHEN nt = 3 THEN v END) AS q3
  FROM (
    SELECT depression_score AS v, NTILE(4) OVER (ORDER BY depression_score) AS nt
    FROM gaming_mental.gaming_limpo
  ) AS t_depression_score
),
q_social_interaction_score AS (
  SELECT
    MAX(CASE WHEN nt = 1 THEN v END) AS q1,
    MAX(CASE WHEN nt = 2 THEN v END) AS q2,
    MAX(CASE WHEN nt = 3 THEN v END) AS q3
  FROM (
    SELECT social_interaction_score AS v, NTILE(4) OVER (ORDER BY social_interaction_score) AS nt
    FROM gaming_mental.gaming_limpo
  ) AS t_social_interaction_score
),
q_relationship_satisfaction AS (
  SELECT
    MAX(CASE WHEN nt = 1 THEN v END) AS q1,
    MAX(CASE WHEN nt = 2 THEN v END) AS q2,
    MAX(CASE WHEN nt = 3 THEN v END) AS q3
  FROM (
    SELECT relationship_satisfaction AS v, NTILE(4) OVER (ORDER BY relationship_satisfaction) AS nt
    FROM gaming_mental.gaming_limpo
  ) AS t_relationship_satisfaction
),
q_academic_performance AS (
  SELECT
    MAX(CASE WHEN nt = 1 THEN v END) AS q1,
    MAX(CASE WHEN nt = 2 THEN v END) AS q2,
    MAX(CASE WHEN nt = 3 THEN v END) AS q3
  FROM (
    SELECT academic_performance AS v, NTILE(4) OVER (ORDER BY academic_performance) AS nt
    FROM gaming_mental.gaming_limpo
  ) AS t_academic_performance
),
q_work_productivity AS (
  SELECT
    MAX(CASE WHEN nt = 1 THEN v END) AS q1,
    MAX(CASE WHEN nt = 2 THEN v END) AS q2,
    MAX(CASE WHEN nt = 3 THEN v END) AS q3
  FROM (
    SELECT work_productivity AS v, NTILE(4) OVER (ORDER BY work_productivity) AS nt
    FROM gaming_mental.gaming_limpo
  ) AS t_work_productivity
),
q_addiction_level AS (
  SELECT
    MAX(CASE WHEN nt = 1 THEN v END) AS q1,
    MAX(CASE WHEN nt = 2 THEN v END) AS q2,
    MAX(CASE WHEN nt = 3 THEN v END) AS q3
  FROM (
    SELECT addiction_level AS v, NTILE(4) OVER (ORDER BY addiction_level) AS nt
    FROM gaming_mental.gaming_limpo
  ) AS t_addiction_level
),
q_multiplayer_ratio AS (
  SELECT
    MAX(CASE WHEN nt = 1 THEN v END) AS q1,
    MAX(CASE WHEN nt = 2 THEN v END) AS q2,
    MAX(CASE WHEN nt = 3 THEN v END) AS q3
  FROM (
    SELECT multiplayer_ratio AS v, NTILE(4) OVER (ORDER BY multiplayer_ratio) AS nt
    FROM gaming_mental.gaming_limpo
  ) AS t_multiplayer_ratio
),
q_toxic_exposure AS (
  SELECT
    MAX(CASE WHEN nt = 1 THEN v END) AS q1,
    MAX(CASE WHEN nt = 2 THEN v END) AS q2,
    MAX(CASE WHEN nt = 3 THEN v END) AS q3
  FROM (
    SELECT toxic_exposure AS v, NTILE(4) OVER (ORDER BY toxic_exposure) AS nt
    FROM gaming_mental.gaming_limpo
  ) AS t_toxic_exposure
),
q_violent_games_ratio AS (
  SELECT
    MAX(CASE WHEN nt = 1 THEN v END) AS q1,
    MAX(CASE WHEN nt = 2 THEN v END) AS q2,
    MAX(CASE WHEN nt = 3 THEN v END) AS q3
  FROM (
    SELECT violent_games_ratio AS v, NTILE(4) OVER (ORDER BY violent_games_ratio) AS nt
    FROM gaming_mental.gaming_limpo
  ) AS t_violent_games_ratio
),
q_mobile_gaming_ratio AS (
  SELECT
    MAX(CASE WHEN nt = 1 THEN v END) AS q1,
    MAX(CASE WHEN nt = 2 THEN v END) AS q2,
    MAX(CASE WHEN nt = 3 THEN v END) AS q3
  FROM (
    SELECT mobile_gaming_ratio AS v, NTILE(4) OVER (ORDER BY mobile_gaming_ratio) AS nt
    FROM gaming_mental.gaming_limpo
  ) AS t_mobile_gaming_ratio
),
q_night_gaming_ratio AS (
  SELECT
    MAX(CASE WHEN nt = 1 THEN v END) AS q1,
    MAX(CASE WHEN nt = 2 THEN v END) AS q2,
    MAX(CASE WHEN nt = 3 THEN v END) AS q3
  FROM (
    SELECT night_gaming_ratio AS v, NTILE(4) OVER (ORDER BY night_gaming_ratio) AS nt
    FROM gaming_mental.gaming_limpo
  ) AS t_night_gaming_ratio
),
q_weekend_gaming_hours AS (
  SELECT
    MAX(CASE WHEN nt = 1 THEN v END) AS q1,
    MAX(CASE WHEN nt = 2 THEN v END) AS q2,
    MAX(CASE WHEN nt = 3 THEN v END) AS q3
  FROM (
    SELECT weekend_gaming_hours AS v, NTILE(4) OVER (ORDER BY weekend_gaming_hours) AS nt
    FROM gaming_mental.gaming_limpo
  ) AS t_weekend_gaming_hours
),
q_streaming_hours AS (
  SELECT
    MAX(CASE WHEN nt = 1 THEN v END) AS q1,
    MAX(CASE WHEN nt = 2 THEN v END) AS q2,
    MAX(CASE WHEN nt = 3 THEN v END) AS q3
  FROM (
    SELECT streaming_hours AS v, NTILE(4) OVER (ORDER BY streaming_hours) AS nt
    FROM gaming_mental.gaming_limpo
  ) AS t_streaming_hours
),
q_microtransactions_spending AS (
  SELECT
    MAX(CASE WHEN nt = 1 THEN v END) AS q1,
    MAX(CASE WHEN nt = 2 THEN v END) AS q2,
    MAX(CASE WHEN nt = 3 THEN v END) AS q3
  FROM (
    SELECT microtransactions_spending AS v, NTILE(4) OVER (ORDER BY microtransactions_spending) AS nt
    FROM gaming_mental.gaming_limpo
  ) AS t_microtransactions_spending
),
q_loneliness_score AS (
  SELECT
    MAX(CASE WHEN nt = 1 THEN v END) AS q1,
    MAX(CASE WHEN nt = 2 THEN v END) AS q2,
    MAX(CASE WHEN nt = 3 THEN v END) AS q3
  FROM (
    SELECT loneliness_score AS v, NTILE(4) OVER (ORDER BY loneliness_score) AS nt
    FROM gaming_mental.gaming_limpo
  ) AS t_loneliness_score
),
q_aggression_score AS (
  SELECT
    MAX(CASE WHEN nt = 1 THEN v END) AS q1,
    MAX(CASE WHEN nt = 2 THEN v END) AS q2,
    MAX(CASE WHEN nt = 3 THEN v END) AS q3
  FROM (
    SELECT aggression_score AS v, NTILE(4) OVER (ORDER BY aggression_score) AS nt
    FROM gaming_mental.gaming_limpo
  ) AS t_aggression_score
),
q_happiness_score AS (
  SELECT
    MAX(CASE WHEN nt = 1 THEN v END) AS q1,
    MAX(CASE WHEN nt = 2 THEN v END) AS q2,
    MAX(CASE WHEN nt = 3 THEN v END) AS q3
  FROM (
    SELECT happiness_score AS v, NTILE(4) OVER (ORDER BY happiness_score) AS nt
    FROM gaming_mental.gaming_limpo
  ) AS t_happiness_score
),
q_bmi AS (
  SELECT
    MAX(CASE WHEN nt = 1 THEN v END) AS q1,
    MAX(CASE WHEN nt = 2 THEN v END) AS q2,
    MAX(CASE WHEN nt = 3 THEN v END) AS q3
  FROM (
    SELECT bmi AS v, NTILE(4) OVER (ORDER BY bmi) AS nt
    FROM gaming_mental.gaming_limpo
  ) AS t_bmi
),
q_screen_time_total AS (
  SELECT
    MAX(CASE WHEN nt = 1 THEN v END) AS q1,
    MAX(CASE WHEN nt = 2 THEN v END) AS q2,
    MAX(CASE WHEN nt = 3 THEN v END) AS q3
  FROM (
    SELECT screen_time_total AS v, NTILE(4) OVER (ORDER BY screen_time_total) AS nt
    FROM gaming_mental.gaming_limpo
  ) AS t_screen_time_total
),
q_eye_strain_score AS (
  SELECT
    MAX(CASE WHEN nt = 1 THEN v END) AS q1,
    MAX(CASE WHEN nt = 2 THEN v END) AS q2,
    MAX(CASE WHEN nt = 3 THEN v END) AS q3
  FROM (
    SELECT eye_strain_score AS v, NTILE(4) OVER (ORDER BY eye_strain_score) AS nt
    FROM gaming_mental.gaming_limpo
  ) AS t_eye_strain_score
),
q_back_pain_score AS (
  SELECT
    MAX(CASE WHEN nt = 1 THEN v END) AS q1,
    MAX(CASE WHEN nt = 2 THEN v END) AS q2,
    MAX(CASE WHEN nt = 3 THEN v END) AS q3
  FROM (
    SELECT back_pain_score AS v, NTILE(4) OVER (ORDER BY back_pain_score) AS nt
    FROM gaming_mental.gaming_limpo
  ) AS t_back_pain_score
),
marcado AS (
  SELECT
    b.id_player,
    b.age,
    b.gender,
    b.income,
    b.daily_gaming_hours,
    b.weekly_sessions,
    b.years_gaming,
    b.sleep_hours,
    b.caffeine_intake,
    b.exercise_hours,
    b.stress_level,
    b.anxiety_score,
    b.depression_score,
    b.social_interaction_score,
    b.relationship_satisfaction,
    b.academic_performance,
    b.work_productivity,
    b.addiction_level,
    b.multiplayer_ratio,
    b.toxic_exposure,
    b.violent_games_ratio,
    b.mobile_gaming_ratio,
    b.night_gaming_ratio,
    b.weekend_gaming_hours,
    b.friends_gaming_count,
    b.online_friends,
    b.streaming_hours,
    b.esports_interest,
    b.headset_usage,
    b.microtransactions_spending,
    b.parental_supervision,
    b.loneliness_score,
    b.aggression_score,
    b.happiness_score,
    b.bmi,
    b.screen_time_total,
    b.eye_strain_score,
    b.back_pain_score,
    b.competitive_rank,
    b.internet_quality,
    b.n_valores_imputados,
    CASE WHEN b.age < 18 THEN 'menor_18'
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
       ELSE 'alto' END AS categoria_vicio,
    CASE WHEN b.income < q_income.q1 - 1.5 * (q_income.q3 - q_income.q1) OR b.income > q_income.q3 + 1.5 * (q_income.q3 - q_income.q1) THEN 1 ELSE 0 END AS outlier_income,
    CASE WHEN b.daily_gaming_hours < q_daily_gaming_hours.q1 - 1.5 * (q_daily_gaming_hours.q3 - q_daily_gaming_hours.q1) OR b.daily_gaming_hours > q_daily_gaming_hours.q3 + 1.5 * (q_daily_gaming_hours.q3 - q_daily_gaming_hours.q1) THEN 1 ELSE 0 END AS outlier_daily_gaming_hours,
    CASE WHEN b.sleep_hours < q_sleep_hours.q1 - 1.5 * (q_sleep_hours.q3 - q_sleep_hours.q1) OR b.sleep_hours > q_sleep_hours.q3 + 1.5 * (q_sleep_hours.q3 - q_sleep_hours.q1) THEN 1 ELSE 0 END AS outlier_sleep_hours,
    CASE WHEN b.caffeine_intake < q_caffeine_intake.q1 - 1.5 * (q_caffeine_intake.q3 - q_caffeine_intake.q1) OR b.caffeine_intake > q_caffeine_intake.q3 + 1.5 * (q_caffeine_intake.q3 - q_caffeine_intake.q1) THEN 1 ELSE 0 END AS outlier_caffeine_intake,
    CASE WHEN b.exercise_hours < q_exercise_hours.q1 - 1.5 * (q_exercise_hours.q3 - q_exercise_hours.q1) OR b.exercise_hours > q_exercise_hours.q3 + 1.5 * (q_exercise_hours.q3 - q_exercise_hours.q1) THEN 1 ELSE 0 END AS outlier_exercise_hours,
    CASE WHEN b.anxiety_score < q_anxiety_score.q1 - 1.5 * (q_anxiety_score.q3 - q_anxiety_score.q1) OR b.anxiety_score > q_anxiety_score.q3 + 1.5 * (q_anxiety_score.q3 - q_anxiety_score.q1) THEN 1 ELSE 0 END AS outlier_anxiety_score,
    CASE WHEN b.depression_score < q_depression_score.q1 - 1.5 * (q_depression_score.q3 - q_depression_score.q1) OR b.depression_score > q_depression_score.q3 + 1.5 * (q_depression_score.q3 - q_depression_score.q1) THEN 1 ELSE 0 END AS outlier_depression_score,
    CASE WHEN b.social_interaction_score < q_social_interaction_score.q1 - 1.5 * (q_social_interaction_score.q3 - q_social_interaction_score.q1) OR b.social_interaction_score > q_social_interaction_score.q3 + 1.5 * (q_social_interaction_score.q3 - q_social_interaction_score.q1) THEN 1 ELSE 0 END AS outlier_social_interaction_score,
    CASE WHEN b.relationship_satisfaction < q_relationship_satisfaction.q1 - 1.5 * (q_relationship_satisfaction.q3 - q_relationship_satisfaction.q1) OR b.relationship_satisfaction > q_relationship_satisfaction.q3 + 1.5 * (q_relationship_satisfaction.q3 - q_relationship_satisfaction.q1) THEN 1 ELSE 0 END AS outlier_relationship_satisfaction,
    CASE WHEN b.academic_performance < q_academic_performance.q1 - 1.5 * (q_academic_performance.q3 - q_academic_performance.q1) OR b.academic_performance > q_academic_performance.q3 + 1.5 * (q_academic_performance.q3 - q_academic_performance.q1) THEN 1 ELSE 0 END AS outlier_academic_performance,
    CASE WHEN b.work_productivity < q_work_productivity.q1 - 1.5 * (q_work_productivity.q3 - q_work_productivity.q1) OR b.work_productivity > q_work_productivity.q3 + 1.5 * (q_work_productivity.q3 - q_work_productivity.q1) THEN 1 ELSE 0 END AS outlier_work_productivity,
    CASE WHEN b.addiction_level < q_addiction_level.q1 - 1.5 * (q_addiction_level.q3 - q_addiction_level.q1) OR b.addiction_level > q_addiction_level.q3 + 1.5 * (q_addiction_level.q3 - q_addiction_level.q1) THEN 1 ELSE 0 END AS outlier_addiction_level,
    CASE WHEN b.multiplayer_ratio < q_multiplayer_ratio.q1 - 1.5 * (q_multiplayer_ratio.q3 - q_multiplayer_ratio.q1) OR b.multiplayer_ratio > q_multiplayer_ratio.q3 + 1.5 * (q_multiplayer_ratio.q3 - q_multiplayer_ratio.q1) THEN 1 ELSE 0 END AS outlier_multiplayer_ratio,
    CASE WHEN b.toxic_exposure < q_toxic_exposure.q1 - 1.5 * (q_toxic_exposure.q3 - q_toxic_exposure.q1) OR b.toxic_exposure > q_toxic_exposure.q3 + 1.5 * (q_toxic_exposure.q3 - q_toxic_exposure.q1) THEN 1 ELSE 0 END AS outlier_toxic_exposure,
    CASE WHEN b.violent_games_ratio < q_violent_games_ratio.q1 - 1.5 * (q_violent_games_ratio.q3 - q_violent_games_ratio.q1) OR b.violent_games_ratio > q_violent_games_ratio.q3 + 1.5 * (q_violent_games_ratio.q3 - q_violent_games_ratio.q1) THEN 1 ELSE 0 END AS outlier_violent_games_ratio,
    CASE WHEN b.mobile_gaming_ratio < q_mobile_gaming_ratio.q1 - 1.5 * (q_mobile_gaming_ratio.q3 - q_mobile_gaming_ratio.q1) OR b.mobile_gaming_ratio > q_mobile_gaming_ratio.q3 + 1.5 * (q_mobile_gaming_ratio.q3 - q_mobile_gaming_ratio.q1) THEN 1 ELSE 0 END AS outlier_mobile_gaming_ratio,
    CASE WHEN b.night_gaming_ratio < q_night_gaming_ratio.q1 - 1.5 * (q_night_gaming_ratio.q3 - q_night_gaming_ratio.q1) OR b.night_gaming_ratio > q_night_gaming_ratio.q3 + 1.5 * (q_night_gaming_ratio.q3 - q_night_gaming_ratio.q1) THEN 1 ELSE 0 END AS outlier_night_gaming_ratio,
    CASE WHEN b.weekend_gaming_hours < q_weekend_gaming_hours.q1 - 1.5 * (q_weekend_gaming_hours.q3 - q_weekend_gaming_hours.q1) OR b.weekend_gaming_hours > q_weekend_gaming_hours.q3 + 1.5 * (q_weekend_gaming_hours.q3 - q_weekend_gaming_hours.q1) THEN 1 ELSE 0 END AS outlier_weekend_gaming_hours,
    CASE WHEN b.streaming_hours < q_streaming_hours.q1 - 1.5 * (q_streaming_hours.q3 - q_streaming_hours.q1) OR b.streaming_hours > q_streaming_hours.q3 + 1.5 * (q_streaming_hours.q3 - q_streaming_hours.q1) THEN 1 ELSE 0 END AS outlier_streaming_hours,
    CASE WHEN b.microtransactions_spending < q_microtransactions_spending.q1 - 1.5 * (q_microtransactions_spending.q3 - q_microtransactions_spending.q1) OR b.microtransactions_spending > q_microtransactions_spending.q3 + 1.5 * (q_microtransactions_spending.q3 - q_microtransactions_spending.q1) THEN 1 ELSE 0 END AS outlier_microtransactions_spending,
    CASE WHEN b.loneliness_score < q_loneliness_score.q1 - 1.5 * (q_loneliness_score.q3 - q_loneliness_score.q1) OR b.loneliness_score > q_loneliness_score.q3 + 1.5 * (q_loneliness_score.q3 - q_loneliness_score.q1) THEN 1 ELSE 0 END AS outlier_loneliness_score,
    CASE WHEN b.aggression_score < q_aggression_score.q1 - 1.5 * (q_aggression_score.q3 - q_aggression_score.q1) OR b.aggression_score > q_aggression_score.q3 + 1.5 * (q_aggression_score.q3 - q_aggression_score.q1) THEN 1 ELSE 0 END AS outlier_aggression_score,
    CASE WHEN b.happiness_score < q_happiness_score.q1 - 1.5 * (q_happiness_score.q3 - q_happiness_score.q1) OR b.happiness_score > q_happiness_score.q3 + 1.5 * (q_happiness_score.q3 - q_happiness_score.q1) THEN 1 ELSE 0 END AS outlier_happiness_score,
    CASE WHEN b.bmi < q_bmi.q1 - 1.5 * (q_bmi.q3 - q_bmi.q1) OR b.bmi > q_bmi.q3 + 1.5 * (q_bmi.q3 - q_bmi.q1) THEN 1 ELSE 0 END AS outlier_bmi,
    CASE WHEN b.screen_time_total < q_screen_time_total.q1 - 1.5 * (q_screen_time_total.q3 - q_screen_time_total.q1) OR b.screen_time_total > q_screen_time_total.q3 + 1.5 * (q_screen_time_total.q3 - q_screen_time_total.q1) THEN 1 ELSE 0 END AS outlier_screen_time_total,
    CASE WHEN b.eye_strain_score < q_eye_strain_score.q1 - 1.5 * (q_eye_strain_score.q3 - q_eye_strain_score.q1) OR b.eye_strain_score > q_eye_strain_score.q3 + 1.5 * (q_eye_strain_score.q3 - q_eye_strain_score.q1) THEN 1 ELSE 0 END AS outlier_eye_strain_score,
    CASE WHEN b.back_pain_score < q_back_pain_score.q1 - 1.5 * (q_back_pain_score.q3 - q_back_pain_score.q1) OR b.back_pain_score > q_back_pain_score.q3 + 1.5 * (q_back_pain_score.q3 - q_back_pain_score.q1) THEN 1 ELSE 0 END AS outlier_back_pain_score
  FROM gaming_mental.gaming_limpo AS b
  CROSS JOIN q_income
  CROSS JOIN q_daily_gaming_hours
  CROSS JOIN q_sleep_hours
  CROSS JOIN q_caffeine_intake
  CROSS JOIN q_exercise_hours
  CROSS JOIN q_anxiety_score
  CROSS JOIN q_depression_score
  CROSS JOIN q_social_interaction_score
  CROSS JOIN q_relationship_satisfaction
  CROSS JOIN q_academic_performance
  CROSS JOIN q_work_productivity
  CROSS JOIN q_addiction_level
  CROSS JOIN q_multiplayer_ratio
  CROSS JOIN q_toxic_exposure
  CROSS JOIN q_violent_games_ratio
  CROSS JOIN q_mobile_gaming_ratio
  CROSS JOIN q_night_gaming_ratio
  CROSS JOIN q_weekend_gaming_hours
  CROSS JOIN q_streaming_hours
  CROSS JOIN q_microtransactions_spending
  CROSS JOIN q_loneliness_score
  CROSS JOIN q_aggression_score
  CROSS JOIN q_happiness_score
  CROSS JOIN q_bmi
  CROSS JOIN q_screen_time_total
  CROSS JOIN q_eye_strain_score
  CROSS JOIN q_back_pain_score
)
SELECT
  *,
  (outlier_income + outlier_daily_gaming_hours + outlier_sleep_hours + outlier_caffeine_intake + outlier_exercise_hours + outlier_anxiety_score + outlier_depression_score + outlier_social_interaction_score + outlier_relationship_satisfaction + outlier_academic_performance + outlier_work_productivity + outlier_addiction_level + outlier_multiplayer_ratio + outlier_toxic_exposure + outlier_violent_games_ratio + outlier_mobile_gaming_ratio + outlier_night_gaming_ratio + outlier_weekend_gaming_hours + outlier_streaming_hours + outlier_microtransactions_spending + outlier_loneliness_score + outlier_aggression_score + outlier_happiness_score + outlier_bmi + outlier_screen_time_total + outlier_eye_strain_score + outlier_back_pain_score) AS qtd_outliers
FROM marcado;
