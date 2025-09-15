-- PostgreSQL DDL for E-commerce Funnel Project
CREATE TABLE IF NOT EXISTS users (
    user_id      INT PRIMARY KEY,
    signup_date  DATE,
    acq_channel  TEXT,
    country      TEXT,
    default_device TEXT
);

CREATE TABLE IF NOT EXISTS products (
    product_id   INT PRIMARY KEY,
    category     TEXT,
    subcategory  TEXT,
    price        NUMERIC(10,2)
);

CREATE TABLE IF NOT EXISTS events (
    event_id     BIGINT PRIMARY KEY,
    event_time   TIMESTAMP,
    user_id      INT REFERENCES users(user_id),
    session_id   TEXT,
    event_type   TEXT CHECK (event_type IN ('view','add_to_cart','checkout','purchase')),
    product_id   INT NULL REFERENCES products(product_id),
    source       TEXT,
    device       TEXT
);

CREATE TABLE IF NOT EXISTS orders (
    order_id     BIGINT PRIMARY KEY,
    user_id      INT REFERENCES users(user_id),
    order_time   TIMESTAMP,
    session_id   TEXT,
    order_amount NUMERIC(12,2)
);