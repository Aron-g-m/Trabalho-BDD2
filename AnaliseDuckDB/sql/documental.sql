CREATE OR REPLACE VIEW analise.estudantes AS
SELECT
    row_number() OVER ()           AS id_estudante,
    "Gender"                       AS genero,
    "Age"                          AS idade,
    "Education Level"              AS nivel_educacional,
    "Screen Time (hrs/day)"        AS horas_tela_dia,
    "Sleep Duration (hrs)"         AS horas_sono,
    "Physical Activity (hrs/week)" AS horas_atividade_semana,
    "Stress Level"                 AS nivel_estresse,
    "Anxious Before Exams"         AS ansioso_antes_provas,
    "Academic Performance Change"  AS mudanca_desempenho
FROM doc.db_responses;