CREATE TABLE categories (category_id INT PRIMARY KEY, name VARCHAR(100));
CREATE TABLE suppliers (supplier_id INT PRIMARY KEY, name VARCHAR(100));
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    name VARCHAR(200),
    category_id INT,
    supplier_id INT,
    FOREIGN KEY (category_id) REFERENCES categories(category_id),
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);
CREATE TABLE inventory (
    inventory_id INT PRIMARY KEY,
    product_id INT,
    quantity INT,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
CREATE TABLE orders (order_id INT PRIMARY KEY, order_date DATE);
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
CREATE INDEX idx_product_name ON products(name);
CREATE INDEX idx_category_id ON products(category_id);
CREATE INDEX idx_supplier_id ON products(supplier_id);
EXPLAIN SELECT * FROM products WHERE category_id = 1 AND name LIKE '%phone%';
SELECT product_id, SUM(quantity) AS total_sold FROM order_items
GROUP BY product_id HAVING total_sold = (
  SELECT MAX(total_quantity) FROM (
    SELECT SUM(quantity) AS total_quantity FROM order_items GROUP BY product_id
  ) AS sub
);
CREATE TABLE product_sales_summary AS
SELECT p.product_id, p.name, c.name AS category, s.name AS supplier, SUM(oi.quantity) AS total_sold
FROM products p
JOIN categories c ON p.category_id = c.category_id
JOIN suppliers s ON p.supplier_id = s.supplier_id
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id;
SELECT * FROM product_sales_summary ORDER BY total_sold DESC LIMIT 10;
