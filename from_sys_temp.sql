-- Продолжение под пользователем sys_test
-- Второй файл для удобства ассоциаций DBeaver
-- 1.7 
DROP DATABASE IF EXISTS sakila;
CREATE DATABASE sakila;
-- 2
SELECT 
    table_name,
    column_name
FROM information_schema.key_column_usage
WHERE constraint_name = 'PRIMARY'
  AND table_schema = 'sakila'