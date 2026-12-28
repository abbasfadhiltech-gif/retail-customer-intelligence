CREATE ROLE ai_reader LOGIN PASSWORD '**********';
GRANT USAGE ON SCHEMA star to ai_reader;
GRANT SELECT ON ALL TABLES IN SCHEMA star to ai_reader;
ALTER DEFAULT PRIVILEGES IN SCHEMA star GRANT SELECT ON TABLES to ai_reader;
ALTER ROLE ai_reader SET statement_timeout = '30s';