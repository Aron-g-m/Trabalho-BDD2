MODEL (
  name gaming_mental.gaming_escalado,
  kind VIEW,
  dialect mysql,
  grain id_player,
  audits (
    number_of_rows(threshold := 1),
    unique_values(columns := (id_player))
  )
);

-- Min-max (0 a 1) das variáveis numéricas (exceto a binária headset_usage)
SELECT
  id_player,
  ROUND((age - MIN(age) OVER ()) / NULLIF(MAX(age) OVER () - MIN(age) OVER (), 0), 4) AS age_mm,
  ROUND((income - MIN(income) OVER ()) / NULLIF(MAX(income) OVER () - MIN(income) OVER (), 0), 4) AS income_mm,
  ROUND((daily_gaming_hours - MIN(daily_gaming_hours) OVER ()) / NULLIF(MAX(daily_gaming_hours) OVER () - MIN(daily_gaming_hours) OVER (), 0), 4) AS daily_gaming_hours_mm,
  ROUND((weekly_sessions - MIN(weekly_sessions) OVER ()) / NULLIF(MAX(weekly_sessions) OVER () - MIN(weekly_sessions) OVER (), 0), 4) AS weekly_sessions_mm,
  ROUND((years_gaming - MIN(years_gaming) OVER ()) / NULLIF(MAX(years_gaming) OVER () - MIN(years_gaming) OVER (), 0), 4) AS years_gaming_mm,
  ROUND((sleep_hours - MIN(sleep_hours) OVER ()) / NULLIF(MAX(sleep_hours) OVER () - MIN(sleep_hours) OVER (), 0), 4) AS sleep_hours_mm,
  ROUND((caffeine_intake - MIN(caffeine_intake) OVER ()) / NULLIF(MAX(caffeine_intake) OVER () - MIN(caffeine_intake) OVER (), 0), 4) AS caffeine_intake_mm,
  ROUND((exercise_hours - MIN(exercise_hours) OVER ()) / NULLIF(MAX(exercise_hours) OVER () - MIN(exercise_hours) OVER (), 0), 4) AS exercise_hours_mm,
  ROUND((stress_level - MIN(stress_level) OVER ()) / NULLIF(MAX(stress_level) OVER () - MIN(stress_level) OVER (), 0), 4) AS stress_level_mm,
  ROUND((anxiety_score - MIN(anxiety_score) OVER ()) / NULLIF(MAX(anxiety_score) OVER () - MIN(anxiety_score) OVER (), 0), 4) AS anxiety_score_mm,
  ROUND((depression_score - MIN(depression_score) OVER ()) / NULLIF(MAX(depression_score) OVER () - MIN(depression_score) OVER (), 0), 4) AS depression_score_mm,
  ROUND((social_interaction_score - MIN(social_interaction_score) OVER ()) / NULLIF(MAX(social_interaction_score) OVER () - MIN(social_interaction_score) OVER (), 0), 4) AS social_interaction_score_mm,
  ROUND((relationship_satisfaction - MIN(relationship_satisfaction) OVER ()) / NULLIF(MAX(relationship_satisfaction) OVER () - MIN(relationship_satisfaction) OVER (), 0), 4) AS relationship_satisfaction_mm,
  ROUND((academic_performance - MIN(academic_performance) OVER ()) / NULLIF(MAX(academic_performance) OVER () - MIN(academic_performance) OVER (), 0), 4) AS academic_performance_mm,
  ROUND((work_productivity - MIN(work_productivity) OVER ()) / NULLIF(MAX(work_productivity) OVER () - MIN(work_productivity) OVER (), 0), 4) AS work_productivity_mm,
  ROUND((addiction_level - MIN(addiction_level) OVER ()) / NULLIF(MAX(addiction_level) OVER () - MIN(addiction_level) OVER (), 0), 4) AS addiction_level_mm,
  ROUND((multiplayer_ratio - MIN(multiplayer_ratio) OVER ()) / NULLIF(MAX(multiplayer_ratio) OVER () - MIN(multiplayer_ratio) OVER (), 0), 4) AS multiplayer_ratio_mm,
  ROUND((toxic_exposure - MIN(toxic_exposure) OVER ()) / NULLIF(MAX(toxic_exposure) OVER () - MIN(toxic_exposure) OVER (), 0), 4) AS toxic_exposure_mm,
  ROUND((violent_games_ratio - MIN(violent_games_ratio) OVER ()) / NULLIF(MAX(violent_games_ratio) OVER () - MIN(violent_games_ratio) OVER (), 0), 4) AS violent_games_ratio_mm,
  ROUND((mobile_gaming_ratio - MIN(mobile_gaming_ratio) OVER ()) / NULLIF(MAX(mobile_gaming_ratio) OVER () - MIN(mobile_gaming_ratio) OVER (), 0), 4) AS mobile_gaming_ratio_mm,
  ROUND((night_gaming_ratio - MIN(night_gaming_ratio) OVER ()) / NULLIF(MAX(night_gaming_ratio) OVER () - MIN(night_gaming_ratio) OVER (), 0), 4) AS night_gaming_ratio_mm,
  ROUND((weekend_gaming_hours - MIN(weekend_gaming_hours) OVER ()) / NULLIF(MAX(weekend_gaming_hours) OVER () - MIN(weekend_gaming_hours) OVER (), 0), 4) AS weekend_gaming_hours_mm,
  ROUND((friends_gaming_count - MIN(friends_gaming_count) OVER ()) / NULLIF(MAX(friends_gaming_count) OVER () - MIN(friends_gaming_count) OVER (), 0), 4) AS friends_gaming_count_mm,
  ROUND((online_friends - MIN(online_friends) OVER ()) / NULLIF(MAX(online_friends) OVER () - MIN(online_friends) OVER (), 0), 4) AS online_friends_mm,
  ROUND((streaming_hours - MIN(streaming_hours) OVER ()) / NULLIF(MAX(streaming_hours) OVER () - MIN(streaming_hours) OVER (), 0), 4) AS streaming_hours_mm,
  ROUND((esports_interest - MIN(esports_interest) OVER ()) / NULLIF(MAX(esports_interest) OVER () - MIN(esports_interest) OVER (), 0), 4) AS esports_interest_mm,
  ROUND((microtransactions_spending - MIN(microtransactions_spending) OVER ()) / NULLIF(MAX(microtransactions_spending) OVER () - MIN(microtransactions_spending) OVER (), 0), 4) AS microtransactions_spending_mm,
  ROUND((parental_supervision - MIN(parental_supervision) OVER ()) / NULLIF(MAX(parental_supervision) OVER () - MIN(parental_supervision) OVER (), 0), 4) AS parental_supervision_mm,
  ROUND((loneliness_score - MIN(loneliness_score) OVER ()) / NULLIF(MAX(loneliness_score) OVER () - MIN(loneliness_score) OVER (), 0), 4) AS loneliness_score_mm,
  ROUND((aggression_score - MIN(aggression_score) OVER ()) / NULLIF(MAX(aggression_score) OVER () - MIN(aggression_score) OVER (), 0), 4) AS aggression_score_mm,
  ROUND((happiness_score - MIN(happiness_score) OVER ()) / NULLIF(MAX(happiness_score) OVER () - MIN(happiness_score) OVER (), 0), 4) AS happiness_score_mm,
  ROUND((bmi - MIN(bmi) OVER ()) / NULLIF(MAX(bmi) OVER () - MIN(bmi) OVER (), 0), 4) AS bmi_mm,
  ROUND((screen_time_total - MIN(screen_time_total) OVER ()) / NULLIF(MAX(screen_time_total) OVER () - MIN(screen_time_total) OVER (), 0), 4) AS screen_time_total_mm,
  ROUND((eye_strain_score - MIN(eye_strain_score) OVER ()) / NULLIF(MAX(eye_strain_score) OVER () - MIN(eye_strain_score) OVER (), 0), 4) AS eye_strain_score_mm,
  ROUND((back_pain_score - MIN(back_pain_score) OVER ()) / NULLIF(MAX(back_pain_score) OVER () - MIN(back_pain_score) OVER (), 0), 4) AS back_pain_score_mm,
  ROUND((competitive_rank - MIN(competitive_rank) OVER ()) / NULLIF(MAX(competitive_rank) OVER () - MIN(competitive_rank) OVER (), 0), 4) AS competitive_rank_mm,
  ROUND((internet_quality - MIN(internet_quality) OVER ()) / NULLIF(MAX(internet_quality) OVER () - MIN(internet_quality) OVER (), 0), 4) AS internet_quality_mm
FROM gaming_mental.gaming_tratado;
