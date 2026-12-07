# Результаты проверки базы данных

## 1. Проверка пользователей и ролей

**Запрос:**
```sql
SELECT u.id, u.login, r.name AS role
FROM users u
JOIN roles r ON r.id = u.role_id;
```

**Результат:** найден пользователь Conf2027 с ролью admin.

## 2. Проверка количества помещений

**Запрос:**
```sql
SELECT COUNT(*) AS rooms_count FROM rooms;
```

**Результат:** 3 помещения. Проверка пройдена.

## 3. Проверка ограничения внешнего ключа

**Запрос:**
```sql
INSERT INTO bookings (user_id, room_id, start_date, payment_method_id)
VALUES (9999, 1, '2026-12-10', 1);
```

**Результат:** получена ожидаемая ошибка ERROR 1452. База данных отклонила добавление бронирования для несуществующего пользователя.

## 4. Проверка создания бронирования

**Запрос:**
```sql
INSERT INTO bookings (user_id, room_id, start_date, payment_method_id)
VALUES (3, 1, '2026-12-10', 1);
```

**Результат:** Query OK, 1 row affected. Бронирование успешно создано.

## 5. Проверка связей между таблицами

**Запрос:**
```sql
SELECT b.id, u.login, r.name AS room, b.start_date,
p.name AS payment, s.name AS status
FROM bookings b
JOIN users u ON u.id = b.user_id
JOIN rooms r ON r.id = b.room_id
JOIN payment_methods p ON p.id = b.payment_method_id
JOIN statuses s ON s.id = b.status_id;
```

**Результат:** получена запись бронирования пользователя Conf2027. Связи между таблицами работают корректно.

## Вывод

В ходе проверки были выполнены пять контрольных SQL-запросов. Проверены пользователи, роли, помещения, создание бронирований и связи между таблицами. Также подтверждена работа ограничения внешнего ключа, которое предотвращает добавление бронирований для несуществующих пользователей. Все проверки завершились ожидаемыми результатами.