# Словарь данных

## 1. clients (Клиенты)
| Поле | Тип | Ограничения | Описание |
|---|---|---|---|
| id | SERIAL | PK | Идентификатор |
| name | VARCHAR(150) | NOT NULL | ФИО |
| phone | VARCHAR(20) | NOT NULL, UNIQUE | Телефон |
| email | VARCHAR(100) | UNIQUE | Email |

## 2. devices (Устройства)
| Поле | Тип | Ограничения | Описание |
|---|---|---|---|
| id | SERIAL | PK | Идентификатор |
| client_id | INT | NOT NULL, FK -> clients(id) ON DELETE RESTRICT | Владелец |
| model | VARCHAR(100) | NOT NULL | Модель |
| serial_number | VARCHAR(100) | | Серийный номер |

## 3. employees (Сотрудники)
| Поле | Тип | Ограничения | Описание |
|---|---|---|---|
| id | SERIAL | PK | Идентификатор |
| name | VARCHAR(150) | NOT NULL | ФИО |
| position | VARCHAR(80) | | Должность |

## 4. order_statuses (Статусы заказов)
| Поле | Тип | Ограничения | Описание |
|---|---|---|---|
| id | SMALLINT | PK | Код статуса |
| name | VARCHAR(50) | NOT NULL | Название статуса |

## 5. services (Каталог услуг)
| Поле | Тип | Ограничения | Описание |
|---|---|---|---|
| id | SERIAL | PK | Идентификатор |
| name | VARCHAR(150) | NOT NULL, UNIQUE | Наименование |
| price | NUMERIC(10,2) | NOT NULL, CHECK (>= 0) | Текущая стоимость |

## 6. orders (Заказы)
| Поле | Тип | Ограничения | Описание |
|---|---|---|---|
| id | SERIAL | PK | Идентификатор |
| device_id | INT | NOT NULL, FK -> devices(id) ON DELETE RESTRICT | Устройство |
| employee_id | INT | NOT NULL, FK -> employees(id) ON DELETE RESTRICT | Ответственный |
| status_id | SMALLINT | NOT NULL, FK -> order_statuses(id) | Статус |
| accept_date | DATE | NOT NULL, DEFAULT CURRENT_DATE | Дата приема |
| planned_end_date | DATE | CHECK (>= accept_date) | Плановая дата |
| actual_end_date | DATE | CHECK (>= accept_date) | Фактическая дата |

## 7. order_items (Позиции заказов, M:N)
| Поле | Тип | Ограничения | Описание |
|---|---|---|---|
| id | SERIAL | PK | Идентификатор |
| order_id | INT | NOT NULL, FK -> orders(id) ON DELETE CASCADE | Заказ |
| service_id | INT | NOT NULL, FK -> services(id) ON DELETE RESTRICT | Услуга |
| quantity | INT | NOT NULL, CHECK (> 0) | Количество |
| price | NUMERIC(10,2) | NOT NULL, CHECK (>= 0) | Цена на момент оформления |
