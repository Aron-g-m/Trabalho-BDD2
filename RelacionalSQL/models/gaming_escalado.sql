MODEL (
  name gaming_mental.gaming_escalado,
  kind VIEW,
  dialect mysql,
  grain id_player
);

-- Min-max (0 a 1) das variáveis numéricas (exceto a binária headset_usage)
SELECT
  t.id_player,
  ROUND((t.age - st.mn_age) / NULLIF(st.mx_age - st.mn_age, 0), 4) AS age_mm,
  ROUND((t.income - st.mn_income) / NULLIF(st.mx_income - st.mn_income, 0), 4) AS income_mm,
  ROUND((t.daily_gaming_hours - st.mn_daily_gaming_hours) / NULLIF(st.mx_daily_gaming_hours - st.mn_daily_gaming_hours, 0), 4) AS daily_gaming_hours_mm,
  ROUND((t.weekly_sessions - st.mn_weekly_sessions) / NULLIF(st.mx_weekly_sessions - st.mn_weekly_sessions, 0), 4) AS weekly_sessions_mm,
  ROUND((t.years_gaming - st.mn_years_gaming) / NULLIF(st.mx_years_gaming - st.mn_years_gaming, 0), 4) AS years_gaming_mm,
  ROUND((t.sleep_hours - st.mn_sleep_hours) / NULLIF(st.mx_sleep_hours - st.mn_sleep_hours, 0), 4) AS sleep_hours_mm,
  ROUND((t.caffeine_intake - st.mn_caffeine_intake) / NULLIF(st.mx_caffeine_intake - st.mn_caffeine_intake, 0), 4) AS caffeine_intake_mm,
  ROUND((t.exercise_hours - st.mn_exercise_hours) / NULLIF(st.mx_exercise_hours - st.mn_exercise_hours, 0), 4) AS exercise_hours_mm,
  ROUND((t.stress_level - st.mn_stress_level) / NULLIF(st.mx_stress_level - st.mn_stress_level, 0), 4) AS stress_level_mm,
  ROUND((t.anxiety_score - st.mn_anxiety_score) / NULLIF(st.mx_anxiety_score - st.mn_anxiety_score, 0), 4) AS anxiety_score_mm,
  ROUND((t.depression_score - st.mn_depression_score) / NULLIF(st.mx_depression_score - st.mn_depression_score, 0), 4) AS depression_score_mm,
  ROUND((t.social_interaction_score - st.mn_social_interaction_score) / NULLIF(st.mx_social_interaction_score - st.mn_social_interaction_score, 0), 4) AS social_interaction_score_mm,
  ROUND((t.relationship_satisfaction - st.mn_relationship_satisfaction) / NULLIF(st.mx_relationship_satisfaction - st.mn_relationship_satisfaction, 0), 4) AS relationship_satisfaction_mm,
  ROUND((t.academic_performance - st.mn_academic_performance) / NULLIF(st.mx_academic_performance - st.mn_academic_performance, 0), 4) AS academic_performance_mm,
  ROUND((t.work_productivity - st.mn_work_productivity) / NULLIF(st.mx_work_productivity - st.mn_work_productivity, 0), 4) AS work_productivity_mm,
  ROUND((t.addiction_level - st.mn_addiction_level) / NULLIF(st.mx_addiction_level - st.mn_addiction_level, 0), 4) AS addiction_level_mm,
  ROUND((t.multiplayer_ratio - st.mn_multiplayer_ratio) / NULLIF(st.mx_multiplayer_ratio - st.mn_multiplayer_ratio, 0), 4) AS multiplayer_ratio_mm,
  ROUND((t.toxic_exposure - st.mn_toxic_exposure) / NULLIF(st.mx_toxic_exposure - st.mn_toxic_exposure, 0), 4) AS toxic_exposure_mm,
  ROUND((t.violent_games_ratio - st.mn_violent_games_ratio) / NULLIF(st.mx_violent_games_ratio - st.mn_violent_games_ratio, 0), 4) AS violent_games_ratio_mm,
  ROUND((t.mobile_gaming_ratio - st.mn_mobile_gaming_ratio) / NULLIF(st.mx_mobile_gaming_ratio - st.mn_mobile_gaming_ratio, 0), 4) AS mobile_gaming_ratio_mm,
  ROUND((t.night_gaming_ratio - st.mn_night_gaming_ratio) / NULLIF(st.mx_night_gaming_ratio - st.mn_night_gaming_ratio, 0), 4) AS night_gaming_ratio_mm,
  ROUND((t.weekend_gaming_hours - st.mn_weekend_gaming_hours) / NULLIF(st.mx_weekend_gaming_hours - st.mn_weekend_gaming_hours, 0), 4) AS weekend_gaming_hours_mm,
  ROUND((t.friends_gaming_count - st.mn_friends_gaming_count) / NULLIF(st.mx_friends_gaming_count - st.mn_friends_gaming_count, 0), 4) AS friends_gaming_count_mm,
  ROUND((t.online_friends - st.mn_online_friends) / NULLIF(st.mx_online_friends - st.mn_online_friends, 0), 4) AS online_friends_mm,
  ROUND((t.streaming_hours - st.mn_streaming_hours) / NULLIF(st.mx_streaming_hours - st.mn_streaming_hours, 0), 4) AS streaming_hours_mm,
  ROUND((t.esports_interest - st.mn_esports_interest) / NULLIF(st.mx_esports_interest - st.mn_esports_interest, 0), 4) AS esports_interest_mm,
  ROUND((t.microtransactions_spending - st.mn_microtransactions_spending) / NULLIF(st.mx_microtransactions_spending - st.mn_microtransactions_spending, 0), 4) AS microtransactions_spending_mm,
  ROUND((t.parental_supervision - st.mn_parental_supervision) / NULLIF(st.mx_parental_supervision - st.mn_parental_supervision, 0), 4) AS parental_supervision_mm,
  ROUND((t.loneliness_score - st.mn_loneliness_score) / NULLIF(st.mx_loneliness_score - st.mn_loneliness_score, 0), 4) AS loneliness_score_mm,
  ROUND((t.aggression_score - st.mn_aggression_score) / NULLIF(st.mx_aggression_score - st.mn_aggression_score, 0), 4) AS aggression_score_mm,
  ROUND((t.happiness_score - st.mn_happiness_score) / NULLIF(st.mx_happiness_score - st.mn_happiness_score, 0), 4) AS happiness_score_mm,
  ROUND((t.bmi - st.mn_bmi) / NULLIF(st.mx_bmi - st.mn_bmi, 0), 4) AS bmi_mm,
  ROUND((t.screen_time_total - st.mn_screen_time_total) / NULLIF(st.mx_screen_time_total - st.mn_screen_time_total, 0), 4) AS screen_time_total_mm,
  ROUND((t.eye_strain_score - st.mn_eye_strain_score) / NULLIF(st.mx_eye_strain_score - st.mn_eye_strain_score, 0), 4) AS eye_strain_score_mm,
  ROUND((t.back_pain_score - st.mn_back_pain_score) / NULLIF(st.mx_back_pain_score - st.mn_back_pain_score, 0), 4) AS back_pain_score_mm,
  ROUND((t.competitive_rank - st.mn_competitive_rank) / NULLIF(st.mx_competitive_rank - st.mn_competitive_rank, 0), 4) AS competitive_rank_mm,
  ROUND((t.internet_quality - st.mn_internet_quality) / NULLIF(st.mx_internet_quality - st.mn_internet_quality, 0), 4) AS internet_quality_mm
FROM gaming_mental.gaming_tratado AS t
CROSS JOIN gaming_mental.gaming_estatisticas AS st;
