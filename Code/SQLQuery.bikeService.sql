
USE master;
GO

IF DB_ID('BikeServiceDB') IS NOT NULL
BEGIN
    ALTER DATABASE BikeServiceDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE BikeServiceDB;
END
GO

CREATE DATABASE BikeServiceDB;
GO

USE BikeServiceDB;
GO

CREATE TABLE Customers
(
    customer_id INT IDENTITY(1,1) PRIMARY KEY,
    full_name NVARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL UNIQUE,
    email VARCHAR(100),
    address NVARCHAR(255),
    created_at DATETIME2 DEFAULT SYSDATETIME()
);

CREATE TABLE Bikes
(
    bike_id INT IDENTITY(1,1) PRIMARY KEY,
    customer_id INT NOT NULL,
    reg_number VARCHAR(20) NOT NULL UNIQUE,
    make NVARCHAR(50) NOT NULL,
    model NVARCHAR(50) NOT NULL,
    year_made SMALLINT,
    engine_no VARCHAR(30),
    chassis_no VARCHAR(30),
    created_at DATETIME2 DEFAULT SYSDATETIME(),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Mechanics
(
    mechanic_id INT IDENTITY(1,1) PRIMARY KEY,
    full_name NVARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    is_active BIT DEFAULT 1
);

CREATE TABLE ServiceTypes
(
    service_id INT IDENTITY(1,1) PRIMARY KEY,
    service_name NVARCHAR(100) NOT NULL UNIQUE,
    description NVARCHAR(255),
    default_price DECIMAL(10,2) NOT NULL,
    tax_percent DECIMAL(5,2) DEFAULT 0,
    is_active BIT DEFAULT 1
);

CREATE TABLE Suppliers
(
    supplier_id INT IDENTITY(1,1) PRIMARY KEY,
    supplier_name NVARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    address NVARCHAR(255)
);

CREATE TABLE Parts
(
    part_id INT IDENTITY(1,1) PRIMARY KEY,
    part_code VARCHAR(30) NOT NULL UNIQUE,
    part_name NVARCHAR(100) NOT NULL,
    supplier_id INT,
    cost_price DECIMAL(10,2) DEFAULT 0,
    selling_price DECIMAL(10,2) NOT NULL,
    tax_percent DECIMAL(5,2) DEFAULT 0,
    stock_qty INT DEFAULT 0,
    reorder_level INT DEFAULT 5,
    is_active BIT DEFAULT 1,
    FOREIGN KEY (supplier_id) REFERENCES Suppliers(supplier_id)
);

CREATE TABLE JobCards
(
    job_card_id INT IDENTITY(1,1) PRIMARY KEY,
    job_card_no VARCHAR(20) NOT NULL UNIQUE,
    customer_id INT NOT NULL,
    bike_id INT NOT NULL,
    mechanic_id INT,
    received_date DATETIME2 DEFAULT SYSDATETIME(),
    delivery_date DATETIME2,
    odometer_km INT,
    complaints NVARCHAR(MAX),
    status VARCHAR(15) DEFAULT 'OPEN',
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (bike_id) REFERENCES Bikes(bike_id),
    FOREIGN KEY (mechanic_id) REFERENCES Mechanics(mechanic_id)
);

CREATE TABLE Invoices
(
    invoice_id INT IDENTITY(1,1) PRIMARY KEY,
    invoice_no VARCHAR(30) NOT NULL UNIQUE,
    job_card_id INT NOT NULL UNIQUE,
    customer_id INT NOT NULL,
    invoice_date DATETIME2 DEFAULT SYSDATETIME(),
    subtotal DECIMAL(12,2) DEFAULT 0,
    discount_amount DECIMAL(12,2) DEFAULT 0,
    tax_amount DECIMAL(12,2) DEFAULT 0,
    grand_total DECIMAL(12,2) DEFAULT 0,
    amount_paid DECIMAL(12,2) DEFAULT 0,
    payment_status VARCHAR(10) DEFAULT 'UNPAID',
    FOREIGN KEY (job_card_id) REFERENCES JobCards(job_card_id),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Payments
(
    payment_id INT IDENTITY(1,1) PRIMARY KEY,
    invoice_id INT NOT NULL,
    payment_date DATETIME2 DEFAULT SYSDATETIME(),
    amount DECIMAL(12,2) NOT NULL,
    method VARCHAR(15) NOT NULL,
    reference_no VARCHAR(50),
    FOREIGN KEY (invoice_id) REFERENCES Invoices(invoice_id)
);
GO
