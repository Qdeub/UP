# Словарь данных (Data Dictionary)

## Сущность: clients (Клиенты)
| Поле | Тип | Ограничения | Описание |
|---|---|---|---|
| id | SERIAL | PK | Уникальный идентификатор |
| name | VARCHAR(150) | NOT NULL | ФИО клиента |
| phone | VARCHAR(20) | NOT NULL, UNIQUE | Контактный телефон |
| email | VARCHAR(100) | UNIQUE | Электронная почта |

## Сущность: devices (Устройства)
| Поле | Тип | Ограничения | Описание |
|---|---|---|---|
| id | SERIAL | PK | Уникальный идентификатор |
| client_id | INT | NOT NULL, FK -> clients(id) | Владелец устройства |
| model | VARCHAR(100) | NOT NULL | Модель устройства |
| serial_number | VARCHAR(100) | | Серийный номер |

## Сущность: employees (Сотрудники)
| Поле | Тип | Ограничения | Описание |
|---|---|---|---|
| id | SERIAL | PK | Уникальный идентификатор |
| name | VARCHAR(150) | NOT NULL | ФИО сотрудника |
| position | VARCHAR(80) | | Должность |

## Сущность: order_statuses (Статусы заказов)
| Поле | Тип | Ограничения | Описание |
|---|---|---|---|
| id | SMALLINT | PK | Код статуса |
| name | VARCHAR(50) | NOT NULL | Название статуса |

## Сущность: services (Услуги)
| Поле | Тип | Ограничения | Описание |
|---|---|---|---|
| id | SERIAL | PK | Уникальный идентификатор |
| name | VARCHAR(150) | NOT NULL, UNIQUE | Название услуги |
| price | NUMERIC(10,2) | NOT NULL, CHECK (>= 0) | Текущая стоимость |

## Сущность: orders (Заказы)
| Поле | Тип | Ограничения | Описание |
|---|---|---|---|
| id | SERIAL | PK | Уникальный идентификатор |
| device_id | INT | NOT NULL, FK -> devices(id) | Устройство в ремонте |
| employee_id | INT | NOT NULL, FK -> employees(id) | Ответственный сотрудник |
| status_id | SMALLINT | NOT NULL, FK -> order_statuses(id) | Текущий статус |
| accept_date | DATE | NOT NULL, DEFAULT CURRENT_DATE | Дата приема |
| planned_end_date | DATE | CHECK (>= accept_date) | Плановая дата завершения |
| actual_end_date | DATE | CHECK (>= accept_date) | Фактическая дата завершения |

## Сущность: order_items (Позиции заказов)
| Поле | Тип | Ограничения | Описание |
|---|---|---|---|
| id | SERIAL | PK | Уникальный идентификатор |
| order_id | INT | NOT NULL, FK -> orders(id) | Ссылка на заказ |
| service_id | INT | NOT NULL, FK -> services(id) | Ссылка на услугу |
| quantity | INT | NOT NULL, CHECK (> 0) | Количество |
| price | NUMERIC(10,2) | NOT NULL, CHECK (>= 0) | Цена на момент оформления |
