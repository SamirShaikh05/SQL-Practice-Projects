-- Sample data for restaurant management

INSERT INTO restaurants (name, location) VALUES
('Domino''s Pizza', 'Delhi'),
('Pizza Hut', 'Mumbai'),
('Burger King', 'Bangalore');

INSERT INTO menus (restaurant_id, item_name, price) VALUES
(1, 'Margherita Pizza', 299.00),
(1, 'Farmhouse Pizza', 499.00),
(2, 'Veg Supreme Pizza', 549.00),
(3, 'Whopper Burger', 249.00);

INSERT INTO customers (name, address) VALUES
('Amit Kumar', 'Delhi'),
('Neha Sharma', 'Mumbai'),
('Rahul Verma', 'Bangalore');

INSERT INTO delivery_agents (name, status) VALUES
('Rakesh', 'Available'),
('Suresh', 'Busy'),
('Akash', 'Available');

INSERT INTO orders (customer_id, restaurant_id, agent_id, total, status) VALUES
(1, 1, 2, 798.00, 'Delivered'),
(2, 2, 1, 549.00, 'Delivered'),
(3, 3, 3, 249.00, 'Cancelled');

INSERT INTO order_items (order_id, menu_id, quantity) VALUES
(1, 1, 1),
(1, 2, 1),
(2, 3, 1),
(3, 4, 1);
