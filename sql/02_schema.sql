-- Скрипт 02: Создание схемы и таблиц
-- Запускать внутри БД service_center

CREATE SCHEMA IF NOT EXISTS sc;
SET search_path TO sc, public;

-- 1. Клиенты
CREATE TABLE clients (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    phone VARCHAR(20) NOT NULL UNIQUE,
    email VARCHAR(100) UNIQUE
);

-- 2. Устройства
CREATE TABLE devices (
    id SERIAL PRIMARY KEY,
    client_id INT NOT NULL REFERENCES clients(id) ON DELETE RESTRICT,
    model VARCHAR(100) NOT NULL,
    serial_number VARCHAR(100)
);

-- 3. Сотрудники
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    position VARCHAR(80)
);

-- 4. Статусы
CREATE TABLE order_statuses (
    id SMALLINT PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);
INSERT INTO order_statuses (id, name) VALUES 
(1, 'Принят'), (2, 'Выполняется'), (3, 'Завершён'), (4, 'Отменён');

-- 5. Услуги
CREATE TABLE services (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0)
);

-- 6. Заказы
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    device_id INT NOT NULL REFERENCES devices(id) ON DELETE RESTRICT,
    employee_id INT NOT NULL REFERENCES employees(id) ON DELETE RESTRICT,
    status_id SMALLINT NOT NULL REFERENCES order_statuses(id),
    accept_date DATE NOT NULL DEFAULT CURRENT_DATE,
    planned_end_date DATE,
    actual_end_date DATE,
    CHECK (planned_end_date >= accept_date),
    CHECK (actual_end_date >= accept_date),
    CONSTRAINT chk_completed_date CHECK (
        (status_id = 3 AND actual_end_date IS NOT NULL) OR 
        (status_id <> 3 AND actual_end_date IS NULL)
    )
);

-- 7. Позиции заказов (M:N)
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    service_id INT NOT NULL REFERENCES services(id) ON DELETE RESTRICT,
    quantity INT NOT NULL CHECK (quantity > 0),
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    UNIQUE(order_id, service_id)
);
