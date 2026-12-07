-- Создание базы данных
CREATE DATABASE IF NOT EXISTS conferences
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

-- Создание пользователя
CREATE USER IF NOT EXISTS 'conf'@'localhost'
    IDENTIFIED BY 'conf_pass_2027';

-- Предоставление прав
GRANT ALL PRIVILEGES ON conferences.* TO 'conf'@'localhost';

FLUSH PRIVILEGES;