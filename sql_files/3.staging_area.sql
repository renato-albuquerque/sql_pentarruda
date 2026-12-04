-- Criação da Staging Area

-- Criação do schema staging
CREATE SCHEMA IF NOT EXISTS staging;

------CRIAÇÃO DA STAGING AREA USANDO LOOPING-------
DO $$ -- Inicia um bloco de código DO
DECLARE -- Declara uma variável r para manter os registros retornados pela consulta
    tabela RECORD;
BEGIN
    -- Informar o schema de origem das Tabelas
    FOR tabela IN (SELECT table_name FROM information_schema.tables WHERE table_schema = 'public') 
    LOOP
        EXECUTE 'CREATE TABLE staging.' || tabela.table_name || ' AS SELECT * FROM public.' || tabela.table_name;
    END LOOP; -- Finaliza o bloco de código principal
END $$; -- Finaliza o bloco de código DO

-- Resultado: Tabelas com dados populados na camada staging.

