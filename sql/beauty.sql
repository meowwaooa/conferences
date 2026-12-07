-- Дополнительная схема базы данных салона красоты

CREATE TABLE beauty_clients (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    phone VARCHAR(20) NOT NULL UNIQUE,
    email VARCHAR(100)
);

CREATE TABLE beauty_masters (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    specialization VARCHAR(100) NOT NULL
);

CREATE TABLE beauty_services (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    duration_minutes SMALLINT UNSIGNED NOT NULL
);

CREATE TABLE beauty_appointment_statuses (
    id TINYINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE beauty_payment_methods (
    id TINYINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE beauty_appointments (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    client_id INT UNSIGNED NOT NULL,
    master_id INT UNSIGNED NOT NULL,
    service_id INT UNSIGNED NOT NULL,
    status_id TINYINT UNSIGNED NOT NULL,
    payment_method_id TINYINT UNSIGNED NOT NULL,
    appointment_date DATETIME NOT NULL,
    CONSTRAINT fk_beauty_client
        FOREIGN KEY (client_id) REFERENCES beauty_clients (id),
    CONSTRAINT fk_beauty_master
        FOREIGN KEY (master_id) REFERENCES beauty_masters (id),
    CONSTRAINT fk_beauty_service
        FOREIGN KEY (service_id) REFERENCES beauty_services (id),
    CONSTRAINT fk_beauty_status
        FOREIGN KEY (status_id)
        REFERENCES beauty_appointment_statuses (id),
    CONSTRAINT fk_beauty_payment
        FOREIGN KEY (payment_method_id)
        REFERENCES beauty_payment_methods (id)
);