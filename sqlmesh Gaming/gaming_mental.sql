SELECT * FROM gaming_mental.respondentes_saude_mental;
ALTER TABLE gaming_mental.respondentes_saude_mental
	ADD COLUMN id_player int auto_increment primary key first;

Describe gaming_mental.respondentes_saude_mental;

SELECT @@tmpdir, @@internal_tmp_mem_storage_engine,
       @@temptable_max_ram, @@temptable_max_mmap, @@tmp_table_size;
       
SELECT table_schema,
       ROUND(SUM(data_length + index_length) / 1024 / 1024) AS mb
FROM information_schema.tables
GROUP BY table_schema
ORDER BY mb DESC;

PURGE BINARY LOGS BEFORE NOW();