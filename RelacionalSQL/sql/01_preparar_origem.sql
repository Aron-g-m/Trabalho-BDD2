-- Executar UMA vez no MySQL Workbench, antes do primeiro "sqlmesh plan".
-- Cria o identificador de cada linha (o CSV importado não tem chave).
ALTER TABLE gaming_mental.respondentes_saude_mental
  ADD COLUMN id_player INT AUTO_INCREMENT PRIMARY KEY FIRST;

-- Conferir nomes e tipos das colunas (numéricas não devem ser TEXT):
DESCRIBE gaming_mental.respondentes_saude_mental;
