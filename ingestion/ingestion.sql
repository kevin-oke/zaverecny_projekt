\set ON_ERROR_STOP on
\encoding UTF8

--CREATE DATABASE inventory_analytics;
CREATE SCHEMA IF NOT EXISTS bronze;

CREATE TABLE IF NOT EXISTS bronze.suppliers (
    supplier_id VARCHAR(7),
    supplier_name VARCHAR(20),
    country_code VARCHAR(5),
    lead_time_days INTEGER,
    reliability_score DECIMAL(4,3),
    _source_file TEXT DEFAULT 'suppliers.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.products (
    product_id VARCHAR(7),
    supplier_id VARCHAR(7),
    sku VARCHAR(15),
    category VARCHAR(20),
    unit_cost DECIMAL(10,2),
    reorder_point INTEGER,
    _source_file TEXT DEFAULT 'products.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.opening_balances (
    opening_balance_id VARCHAR(15),
    product_id VARCHAR(7),
    warehouse_id VARCHAR(4),
    balance_date DATE,
    opening_units INTEGER,
    _source_file TEXT DEFAULT 'inventory_opening_balances.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.purchase_ol (
    purchase_order_line_id VARCHAR(10),
    purchase_order_id VARCHAR(10),
    product_id VARCHAR(7),
    quantity_ordered INTEGER,
    quantity_received INTEGER,
    unit_cost DECIMAL(10,2),
    _source_file TEXT DEFAULT 'purchase_order_lines.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.inventory_movements (
    movement_id VARCHAR(9),
    product_id VARCHAR(7),
    warehouse_id VARCHAR(4),
    movement_at DATE,
    movement_type VARCHAR(20),
    quantity_change INTEGER,
    purchase_order_line_id VARCHAR(10),
    transfer_id VARCHAR(25),
    _source_file TEXT DEFAULT 'inventory_movements.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.purchase_orders (
    purchase_order_id VARCHAR(10),
    supplier_id VARCHAR(7),
    warehouse_id VARCHAR(4),
    ordered_at DATE,
    expected_at DATE,
    received_at DATE,
    status VARCHAR(15),
    _source_file TEXT DEFAULT 'purchase_orders.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS bronze.warehouses (
    warehouse_id VARCHAR(4),
    warehouse_name VARCHAR(30),
    region VARCHAR(20),
    capacity_units INTEGER,
    _source_file TEXT DEFAULT 'warehouses.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);

BEGIN;

TRUNCATE
    bronze.suppliers,
    bronze.products,
    bronze.opening_balances,
    bronze.purchase_ol,
    bronze.inventory_movements,
    bronze.purchase_orders,
    bronze.warehouses;

\COPY bronze.suppliers (supplier_id, supplier_name, country_code, lead_time_days, reliability_score) FROM 'data/suppliers.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',')
\COPY bronze.products (product_id, supplier_id, sku, category, unit_cost, reorder_point) FROM 'data/products.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',')
\COPY bronze.opening_balances (opening_balance_id, product_id, warehouse_id, balance_date, opening_units) FROM 'data/inventory_opening_balances.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',')
\COPY bronze.purchase_ol (purchase_order_line_id, purchase_order_id, product_id, quantity_ordered, quantity_received, unit_cost) FROM 'data/purchase_order_lines.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',')
\COPY bronze.inventory_movements (movement_id, product_id, warehouse_id, movement_at, movement_type, quantity_change, purchase_order_line_id, transfer_id) FROM 'data/inventory_movements.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',')
\COPY bronze.purchase_orders (purchase_order_id, supplier_id, warehouse_id, ordered_at, expected_at, received_at, status) FROM 'data/purchase_orders.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',')
\COPY bronze.warehouses (warehouse_id, warehouse_name, region, capacity_units) FROM 'data/warehouses.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',')

COMMIT;