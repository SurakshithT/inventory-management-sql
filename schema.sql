CREATE TABLE suppliers (
  supplier_id INTEGER PRIMARY KEY,
  supplier_name VARCHAR(100) NOT NULL,
  phone VARCHAR(20)
);

CREATE TABLE products (
  product_id INTEGER PRIMARY KEY,
  product_name VARCHAR(100) NOT NULL,
  supplier_id INTEGER REFERENCES suppliers(supplier_id),
  reorder_level INTEGER NOT NULL
);

CREATE TABLE stock_movements (
  movement_id INTEGER PRIMARY KEY,
  product_id INTEGER REFERENCES products(product_id),
  movement_type VARCHAR(10) CHECK (movement_type IN ('IN', 'OUT')),
  quantity INTEGER NOT NULL,
  movement_date DATE NOT NULL
);

INSERT INTO suppliers VALUES (1, 'Metro Supplies', '9999911111');
INSERT INTO products VALUES (1, 'USB Keyboard', 1, 10), (2, 'Mouse', 1, 15);
INSERT INTO stock_movements VALUES
(1, 1, 'IN', 25, '2026-02-01'),
(2, 1, 'OUT', 8, '2026-02-03'),
(3, 2, 'IN', 30, '2026-02-01');

SELECT p.product_name,
       SUM(CASE WHEN movement_type = 'IN' THEN quantity ELSE -quantity END) AS current_stock
FROM products p
JOIN stock_movements sm ON sm.product_id = p.product_id
GROUP BY p.product_name;
