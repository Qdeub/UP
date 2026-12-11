BEGIN;
INSERT INTO service_center.repair_orders (device_id, employee_id, name, received_at, planned_date, completion_date, status, description) SELECT (i % 30) + 1, (i % 5) + 1, 'Нагрузочный заказ ' || i, CURRENT_DATE - (i % 365), CURRENT_DATE - (i % 365) + 3, CASE WHEN i % 2 = 0 THEN CURRENT_DATE - (i % 365) + 2 ELSE NULL END, CASE WHEN i % 3 = 0 THEN 'completed' WHEN i % 4 = 0 THEN 'cancelled' WHEN i % 2 = 0 THEN 'in_progress' ELSE 'accepted' END, 'Тестовое описание ' || i FROM generate_series(1, 10000) AS i;
COMMIT;
ANALYZE service_center.repair_orders;
