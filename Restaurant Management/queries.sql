-- Revenue per restaurant
SELECT
    r.name AS restaurant,
    SUM(o.total) AS revenue
FROM orders o
JOIN restaurants r ON r.id = o.restaurant_id
WHERE o.status = 'Delivered'
GROUP BY r.id, r.name
ORDER BY revenue DESC;

-- Top selling food items
SELECT
    m.item_name,
    SUM(oi.quantity) AS total_sold
FROM order_items oi
JOIN menus m ON m.id = oi.menu_id
GROUP BY m.id, m.item_name
ORDER BY total_sold DESC;

-- Delivered vs cancelled orders
SELECT
    COUNT(*) FILTER (WHERE status = 'Delivered') AS delivered_orders,
    COUNT(*) FILTER (WHERE status = 'Cancelled') AS cancelled_orders
FROM orders;

-- Restaurants with most orders
SELECT
    r.name AS restaurant,
    COUNT(o.id) AS total_orders
FROM orders o
JOIN restaurants r ON r.id = o.restaurant_id
GROUP BY r.id, r.name
ORDER BY total_orders DESC;
