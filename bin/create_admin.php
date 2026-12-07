<?php

declare(strict_types=1);

$c = require __DIR__ . '/../config/local.php';

$pdo = new PDO(
    "mysql:host={$c['host']};dbname={$c['name']};charset=utf8mb4",
    $c['user'],
    $c['pass'],
    [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]
);

$roleId = $pdo->query(
    "SELECT id FROM roles WHERE name = 'admin'"
)->fetchColumn();

if ($roleId === false) {
    throw new RuntimeException('Роль admin не найдена');
}

$stmt = $pdo->prepare(
    'INSERT INTO users (login, password_hash, full_name, phone, email, role_id)
     VALUES (:login, :hash, :name, :phone, :email, :role_id)
     ON DUPLICATE KEY UPDATE
     password_hash = VALUES(password_hash),
     role_id = VALUES(role_id)'
);

$stmt->execute([
    'login' => 'Conf2027',
    'hash'  => password_hash('Demo77', PASSWORD_DEFAULT),
    'name'  => 'Администратор портала',
    'phone' => '8(000)000-00-00',
    'email' => 'admin@conferences.local',
    'role_id' => $roleId,
]);

echo "Администратор создан\n";