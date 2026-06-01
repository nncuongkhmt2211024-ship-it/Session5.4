CREATE TABLE customers (
       customer_id SERIAL PRIMARY KEY,
       customer_name VARCHAR(100),
       city VARCHAR(50)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date DATE,
    total_amount NUMERIC(10,2)
);

CREATE TABLE order_items (
     item_id SERIAL PRIMARY KEY,
     order_id INT REFERENCES orders(order_id),
     product_name VARCHAR(100),
     quantity INT,
     price NUMERIC(10,2)
);

-- 1. Thêm dữ liệu vào bảng customers
INSERT INTO customers (customer_name, city)
VALUES
    ('Nguyễn Văn A', 'Hà Nội'),
    ('Trần Thị B', 'Đà Nẵng'),
    ('Lê Văn C', 'Hồ Chí Minh'),
    ('Phạm Thị D', 'Hà Nội');

-- 2. Thêm dữ liệu vào bảng orders
INSERT INTO orders (customer_id, order_date, total_amount)
VALUES
    (1, '2026-05-01', 5000.00),
    (1, '2026-05-15', 6000.00),
    (2, '2026-05-10', 3000.00),
    (3, '2026-05-20', 15000.00),
    (4, '2026-05-25', 1000.00);

-- 3. Thêm dữ liệu vào bảng order_items
INSERT INTO order_items (order_id, product_name, quantity, price)
VALUES
    (1, 'Bàn phím cơ Razer', 2, 2500.00),
    (2, 'Màn hình Dell Ultrasharp', 1, 6000.00),
    (3, 'Chuột không dây Logitech', 2, 1500.00),
    (4, 'Macbook Pro M3', 1, 15000.00),
    (5, 'Tai nghe Sony', 1, 1000.00);
--1
SELECT
    c.customer_name AS "Tên khách",
    o.order_date AS "Ngày đặt hàng",
    o.total_amount AS "Tổng tiền"
FROM customers c
         JOIN orders o ON c.customer_id = o.customer_id;
--2
SELECT
    SUM(total_amount) AS "Tổng doanh thu",
    AVG(total_amount) AS "Trung bình giá trị đơn hàng",
    MAX(total_amount) AS "Đơn hàng lớn nhất",
    MIN(total_amount) AS "Đơn hàng nhỏ nhất",
    COUNT(order_id) AS "Số lượng đơn hàng"
FROM orders;
--3
SELECT
    c.city AS "Thành phố",
    SUM(o.total_amount) AS "Tổng doanh thu"
FROM customers c
         JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.city
HAVING SUM(o.total_amount) > 10000;
--4
SELECT
    oi.product_name AS "Tên sản phẩm",
    c.customer_name AS "Tên khách hàng",
    o.order_date AS "Ngày đặt hàng",
    oi.quantity AS "Số lượng",
    oi.price AS "Giá"
FROM customers c
         JOIN orders o ON c.customer_id = o.customer_id
         JOIN order_items oi ON o.order_id = oi.order_id;
--5
SELECT
    c.customer_name,
    SUM(o.total_amount) AS "Tổng doanh thu"
FROM customers c
         JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.total_amount) = (
    -- Truy vấn con: Tìm mức doanh thu lớn nhất (MAX) từ các tổng doanh thu (SUM)
    SELECT MAX(customer_revenue)
    FROM (
             -- Truy vấn con bên trong: Tính tổng doanh thu của từng khách hàng
             SELECT SUM(total_amount) AS customer_revenue
             FROM orders
             GROUP BY customer_id
         ) AS RevenueTable
);