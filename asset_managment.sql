-- Database creation
CREATE DATABASE asset_management_db;

-- Users table
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    role VARCHAR(50) NOT NULL,
    department VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Asset categories table
CREATE TABLE asset_categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT
);

-- Assets table
CREATE TABLE assets (
    id SERIAL PRIMARY KEY,
    asset_tag VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(150) NOT NULL,
    category_id INT NOT NULL,
    purchase_date DATE,
    purchase_cost NUMERIC(12,2),
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Asset assignments table
CREATE TABLE asset_assignments (
    id SERIAL PRIMARY KEY,
    asset_id INT NOT NULL,
    user_id INT NOT NULL,
    assigned_date DATE NOT NULL,
    return_date DATE,
    remarks TEXT
);

-- Asset maintenance table
CREATE TABLE asset_maintenance (
    id SERIAL PRIMARY KEY,
    asset_id INT NOT NULL,
    maintenance_date DATE NOT NULL,
    description TEXT,
    cost NUMERIC(10,2),
    performed_by VARCHAR(150)
);

-- Dummy data insertion

INSERT INTO users (full_name, email, role, department) VALUES
('Alice Johnson', 'alice@company.com', 'admin', 'IT'),
('Bob Smith', 'bob@company.com', 'employee', 'Finance'),
('Charlie Brown', 'charlie@company.com', 'manager', 'Operations');

INSERT INTO users (full_name, email, role, department) VALUES
('David Miller', 'david.hr@company.com', 'manager', 'HR'),
('Sara Wilson', 'sara.hr@company.com', 'employee', 'HR');

INSERT INTO asset_categories (name, description) VALUES
('Laptop', 'Portable computing devices'),
('Mobile Phone', 'Company-issued phones'),
('Vehicle', 'Company-owned vehicles');

INSERT INTO assets (asset_tag, name, category_id, purchase_date, purchase_cost, status) VALUES
('LAP-001', 'Dell Latitude 5420', 1, '2023-01-15', 85000.00, 'assigned'),
('PHN-001', 'iPhone 13', 2, '2023-03-10', 70000.00, 'available'),
('VEH-001', 'Toyota Corolla', 3, '2022-07-01', 1200000.00, 'maintenance');

INSERT INTO asset_assignments (asset_id, user_id, assigned_date, return_date, remarks) VALUES
(1, 2, '2023-02-01', NULL, 'Assigned for daily office work');

INSERT INTO asset_maintenance (asset_id, maintenance_date, description, cost, performed_by) VALUES
(3, '2024-01-05', 'Annual servicing and oil change', 15000.00, 'AutoCare Services');
