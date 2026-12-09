CREATE OR REPLACE VIEW analise.jogadores AS
SELECT
    *,
    (qtd_outliers > 0) AS tem_outlier
FROM rel.gaming_tratado;