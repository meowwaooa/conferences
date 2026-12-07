
<?php

$c = require __DIR__ . '/../config/local.php';

echo '<meta charset="utf-8">';
echo '<h1>Проверка окружения — Конференции.РФ</h1>';
echo '<p>PHP: ' . PHP_VERSION . '</p>';
echo '<p>Драйверы PDO: ' . implode(', ', PDO::getAvailableDrivers()) . '</p>';

try {
    $dsn = 'mysql:host=' . $c['host']
        . ';dbname=' . $c['name']
        . ';charset=utf8mb4';

    new PDO($dsn, $c['user'], $c['pass']);

    echo '<p style="color: green;">База данных доступна</p>';
} catch (PDOException $e) {
    echo '<p style="color: red;">Подключение не удалось: '
        . htmlspecialchars($e->getMessage(), ENT_QUOTES, 'UTF-8')
        . '</p>';
}
