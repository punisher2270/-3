CREATE DATABASE tourism_db;
USE tourism_db;

-- 1. Справочник клиентов
CREATE TABLE clients (
    client_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    email VARCHAR(100),
    passport_number VARCHAR(20) NOT NULL UNIQUE
);

-- 2. Справочник типов туров
CREATE TABLE tour_types (
    tour_type_id INT AUTO_INCREMENT PRIMARY KEY,
    tour_name VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    duration_days INT NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

-- 3. Справочник услуг
CREATE TABLE services (
    service_id INT AUTO_INCREMENT PRIMARY KEY,
    service_name VARCHAR(100) NOT NULL,
    service_price DECIMAL(10,2) NOT NULL
);

-- 4. Справочник менеджеров
CREATE TABLE managers (
    manager_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    position_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL
);

-- 5. Таблица заказов
CREATE TABLE tour_orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    tour_type_id INT NOT NULL,
    service_id INT NULL,
    manager_id INT NOT NULL,
    order_date DATE NOT NULL,
    departure_date DATE NOT NULL,
    people_count INT NOT NULL,
    total_cost DECIMAL(10,2) NOT NULL,
    order_status VARCHAR(30) NOT NULL,

    CONSTRAINT fk_orders_clients
        FOREIGN KEY (client_id) REFERENCES clients(client_id),

    CONSTRAINT fk_orders_tours
        FOREIGN KEY (tour_type_id) REFERENCES tour_types(tour_type_id),

    CONSTRAINT fk_orders_services
        FOREIGN KEY (service_id) REFERENCES services(service_id),

    CONSTRAINT fk_orders_managers
        FOREIGN KEY (manager_id) REFERENCES managers(manager_id)
);
