-- Выполните этот SQL в phpMyAdmin или MySQL-клиенте.
CREATE DATABASE IF NOT EXISTS conferences
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

CREATE USER IF NOT EXISTS 'conferences_user'@'localhost' IDENTIFIED BY '';
GRANT ALL PRIVILEGES ON conferences.* TO 'conferences_user'@'localhost';
FLUSH PRIVILEGES;
