-- O histórico (constancia_states.state) passou de 5 MB e a gravação via
-- constancia_save_compact leva em média 4,5 s, chegando a 7,8 s; o limite
-- padrão do papel authenticated (8 s) cancelava gravações e leituras.
-- PostgREST aplica as configurações do papel personificado a cada requisição.
-- Reverter: alter role authenticated set statement_timeout = '8s'; notify pgrst, 'reload config';
alter role authenticated set statement_timeout = '30s';
notify pgrst, 'reload config';
