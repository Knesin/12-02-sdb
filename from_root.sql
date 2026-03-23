-- 1.2
DROP USER IF EXISTS 'sys_temp'@'localhost';
CREATE USER 'sys_temp'@'localhost' IDENTIFIED BY 'pass';
-- 1.3
SELECT user, host FROM mysql.user;
-- 1.4
GRANT ALL PRIVILEGES ON *.* TO 'sys_temp'@'localhost';
-- 1.5
SHOW GRANTS FOR 'sys_temp'@'localhost';
-- 1.6
RENAME USER 'sys_temp'@'localhost' TO 'sys_temp'@'%';
-- 3
REVOKE ALL PRIVILEGES, GRANT OPTION FROM 'sys_temp'@'%';
GRANT SELECT ON sakila.* TO 'sys_temp'@'%';
SHOW GRANTS FOR 'sys_temp'@'%';
