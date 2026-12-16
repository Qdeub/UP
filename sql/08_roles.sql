-- 08_roles.sql — роли и разграничение прав доступа
SET search_path TO service_center;

-- 1. Прикладные роли (уникальные имена, без повышенных атрибутов)
CREATE ROLE Adzhigaitarov_operator
    LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOINHERIT NOREPLICATION NOBYPASSRLS;
CREATE ROLE Adzhigaitarov_observer
    LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOINHERIT NOREPLICATION NOBYPASSRLS;

-- 2. Снятие прав PUBLIC в пределах собственной базы и схемы
REVOKE ALL ON DATABASE Adzhigaitarov_service_center FROM PUBLIC;
REVOKE ALL ON SCHEMA service_center FROM PUBLIC;
REVOKE CREATE ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL TABLES    IN SCHEMA service_center FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA service_center FROM PUBLIC;

-- 3. Подключение к базе и использование схемы
GRANT CONNECT ON DATABASE Adzhigaitarov_service_center TO Adzhigaitarov_operator, Adzhigaitarov_observer;
GRANT USAGE   ON SCHEMA service_center            TO Adzhigaitarov_operator, Adzhigaitarov_observer;

-- 4. Наблюдатель: только чтение всех рабочих таблиц
GRANT SELECT ON ALL TABLES IN SCHEMA service_center TO Adzhigaitarov_observer;

-- 5. Оператор: чтение всех таблиц, INSERT/UPDATE заказов и позиций
GRANT SELECT ON ALL TABLES IN SCHEMA service_center TO Adzhigaitarov_operator;
GRANT INSERT, UPDATE ON orders, order_items TO Adzhigaitarov_operator;
GRANT USAGE ON SEQUENCE orders_order_id_seq,
                        order_items_order_item_id_seq TO Adzhigaitarov_operator;
