CREATE INDEX idx_repair_orders_status ON service_center.repair_orders(status);
CREATE INDEX idx_repair_orders_device_date ON service_center.repair_orders(device_id, received_at);
CREATE INDEX idx_services_name ON service_center.services(name);
