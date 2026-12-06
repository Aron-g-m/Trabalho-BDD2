# Dicionário de dados e regras de transformação

Chave: `id_player` (inteiro sequencial criado sobre a tabela importada).
Conjunto usado: 25.150 linhas e 39 colunas (38 numéricas e `gender`).
Amostra versionada: 1.000 linhas, em `RelacionalSQL/data/sample/`.

> Este dicionário descreve apenas o conjunto do banco relacional (MySQL). O conjunto do MongoDB tem o seu próprio dicionário, a ser criado por quem o trata.

## Colunas originais (agrupadas só para facilitar a leitura)

| Grupo | Colunas |
|---|---|
| Demografia | `age`, `gender`, `income` |
| Hábitos de jogo | `daily_gaming_hours`, `weekly_sessions`, `years_gaming`, `weekend_gaming_hours`, `multiplayer_ratio`, `violent_games_ratio`, `mobile_gaming_ratio`, `night_gaming_ratio`, `friends_gaming_count`, `online_friends`, `esports_interest`, `headset_usage`, `competitive_rank`, `internet_quality`, `streaming_hours`, `microtransactions_spending`, `toxic_exposure` |
| Saúde e bem-estar | `sleep_hours`, `caffeine_intake`, `exercise_hours`, `stress_level`, `anxiety_score`, `depression_score`, `loneliness_score`, `aggression_score`, `happiness_score`, `addiction_level`, `bmi`, `screen_time_total`, `eye_strain_score`, `back_pain_score` |
| Vida social e desempenho | `social_interaction_score`, `relationship_satisfaction`, `academic_performance`, `work_productivity`, `parental_supervision` |

## Regras aplicadas

**1. Duplicados.** Linhas idênticas em todas as colunas são reduzidas a uma
(permanece a de menor `id_player`).

**2. Valores ausentes.**
- `gender` vazio ou nulo vira `Desconhecido`.
- Colunas numéricas recebem a média; as inteiras/ordinais, a média arredondada.
- `n_valores_imputados` conta quantos campos de cada linha foram preenchidos.

**3. Categorias** (colunas novas em `gaming_tratado`; limites são escolhas de projeto).

| Coluna | Regra |
|---|---|
| `faixa_etaria` | `menor_18` (<18), `18-29`, `30-44`, `45+` |
| `faixa_renda` | quartis de `income`: `baixa`, `media_baixa`, `media_alta`, `alta` |
| `perfil_jogo` | `daily_gaming_hours`: `leve` (<2), `moderado` (<5), `intenso` |
| `categoria_sono` | `sleep_hours`: `insuficiente` (<6), `adequado` (6 a 9), `excessivo` |
| `categoria_imc` | `bmi`: `abaixo_do_peso` (<18,5), `normal` (<25), `sobrepeso` (<30), `obesidade` |
| `categoria_estresse` | `stress_level`: `baixo` (<=3), `medio` (<=7), `alto` |
| `categoria_vicio` | `addiction_level`: `baixo` (<3), `moderado` (<6), `alto` |

**4. Outliers.** Detectados pelo IQR (fator 1,5) em 27 colunas contínuas, com
quartis aproximados por `NTILE` (o MySQL não tem `PERCENTILE_CONT`). Cada coluna
gera `outlier_<coluna>` (0 ou 1), e `qtd_outliers` soma as marcações da linha.
**Os valores originais não são alterados.**

**5. Escalonamento.** Min-max (0 a 1, 4 casas) sobre os valores brutos, em
`gaming_escalado` (colunas `<coluna>_mm`). Fica de fora `headset_usage`, que é binária.
Em colunas com outliers, a maioria dos valores fica comprimida perto de 0.
