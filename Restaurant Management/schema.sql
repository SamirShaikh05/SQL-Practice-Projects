-- Restaurant Management Database Schema

CREATE TABLE restaurants (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

CREATE TABLE menus (
    id SERIAL PRIMARY KEY,
    restaurant_id INT NOT NULL REFERENCES restaurants(id),
    item_name VARCHAR(100) NOT NULL,
    price NUMERIC(10,2) CHECK (price >= 0)
);

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    address VARCHAR(100)
);

CREATE TABLE delivery_agents (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    status VARCHAR(20) CHECK (status IN ('Available', 'Busy'))
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(id),
    restaurant_id INT NOT NULL REFERENCES restaurants(id),
    agent_id INT REFERENCES delivery_agents(id),
    total NUMERIC(10,2) CHECK (total >= 0),
    status VARCHAR(20) CHECK (status IN ('Delivered', 'Cancelled'))
);

CREATE TABLE order_items (
    order_id INT REFERENCES orders(id),
    menu_id INT REFERENCES menus(id),
    quantity INT CHECK (quantity > 0),
    PRIMARY KEY (order_id, menu_id)
);
