-- ============================================
-- AUTOXPRESS SAMPLE DATA
-- Database: autoxpress_db
-- Run after schema.sql on a fresh database.
-- ============================================

USE autoxpress_db;

-- 1. SUPPLIERS
INSERT INTO suppliers
(supplier_id, supplier_name, country, phone, email, address)
VALUES
    (1, 'Global Tyres Ltd', 'Japan', '+256700111222',
     'global@example.com', 'Kampala, Uganda'),
    (2, 'Auto Parts International', 'Germany', '+256700333444',
     'parts@example.com', 'Kampala, Uganda');

-- 2. CUSTOMERS
INSERT INTO customers
(customer_id, first_name, lastname, phone, email, address, customer_type)
VALUES
    (1, 'John', 'Mugisha', '+256701111111',
     'john@example.com', 'Ntinda, Kampala', 'REGULAR'),
    (2, 'Mary', 'Namara', '+256702222222',
     'mary@example.com', 'Mukono, Uganda', 'FLEET');

-- 3. USERS
-- This is a placeholder, NOT a working login password.
-- Replace it with a real bcrypt hash if your login system needs one.
INSERT INTO users
(user_id, first_name, last_name, username, email, password, role, status)
VALUES
    (1, 'Demo', 'Admin', 'demo_admin', 'admin@example.com',
     'REPLACE_WITH_BCRYPT_HASH', 'ADMIN', 'ACTIVE');

-- 4. PRODUCTS
INSERT INTO products
(product_id, sku, name, category, description, unit_price, quantity)
VALUES
    (1, 'TYR-001', 'Michelin Tyre', 'TYRE',
     'Passenger vehicle tyre', 250000.00, 20),
    (2, 'OIL-001', 'Engine Oil 5W-30', 'OIL',
     'Engine oil, 1 litre', 45000.00, 50),
    (3, 'BAT-001', 'Car Battery', 'BATTERY',
     '12V car battery', 350000.00, 10);

-- 5. CLINIC SERVICES
INSERT INTO clinic_services
(service_id, service_name, description, service_price)
VALUES
    (1, 'Oil Change', 'Engine oil replacement', 30000.00),
    (2, 'Tyre Fitting', 'Tyre installation service', 20000.00),
    (3, 'Wheel Alignment', 'Wheel alignment service', 50000.00);

-- 6. IMPORT BATCHES
INSERT INTO import_batches
(batch_id, supplier_id, import_date, country_of_origin, total_cost)
VALUES
    (1, 1, '2026-12-01', 'Japan', 3000000.00),
    (2, 2, '2026-12-05', 'Germany', 1500000.00);

-- 7. BATCH ITEMS
INSERT INTO batch_items
(batch_item_id, batch_id, product_id, quantity, unit_cost)
VALUES
    (1, 1, 1, 10, 180000.00),
    (2, 1, 2, 20, 30000.00),
    (3, 2, 3, 5, 250000.00);

-- 8. SALES
INSERT INTO sales
(sale_id, customer_id, sale_date, total_amount, sale_type, user_id)
VALUES
    (1, 1, '2026-12-10 10:00:00', 250000.00, 'CASH', 1),
    (2, 2, '2026-12-11 11:30:00', 450000.00, 'DEFERRED', 1);

-- 9. SALE ITEMS
INSERT INTO sale_items
(sale_item_id, sale_id, product_id, quantity, unit_price)
VALUES
    (1, 1, 1, 1, 250000.00),
    (2, 2, 3, 1, 350000.00),
    (3, 2, 2, 2, 50000.00);

-- 10. PAYMENTS
INSERT INTO payments
(payment_id, sale_id, amount_paid, payment_method)
VALUES
    (1, 1, 250000.00, 'CASH'),
    (2, 2, 100000.00, 'CASH');

-- 11. CLINIC TRANSACTIONS
INSERT INTO clinic_transactions
(transaction_id, customer_id, service_id, service_date, quantity, total_amount)
VALUES
    (1, 1, 1, '2026-12-12 09:00:00', 1, 30000.00),
    (2, 2, 2, '2026-12-12 14:00:00', 2, 40000.00);g