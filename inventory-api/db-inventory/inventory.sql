CREATE DATABASE IF NOT EXISTS inventory
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE inventory;

CREATE TABLE company (
    id_company INT PRIMARY KEY AUTO_INCREMENT,
    name_company VARCHAR(225) NOT NULL,
    code_company VARCHAR(50) NOT NULL UNIQUE,
    ma_thue VARCHAR(60),
    status BIT DEFAULT 1,
    create_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE roles (
    id_role INT PRIMARY KEY AUTO_INCREMENT,
    id_company INT NOT NULL,
    name_role VARCHAR(50) NOT NULL,
    status BIT DEFAULT 1,
    create_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (id_company, name_role),
    FOREIGN KEY (id_company) REFERENCES company(id_company)
);

CREATE TABLE users (
    id_user INT PRIMARY KEY AUTO_INCREMENT,
    id_role INT NOT NULL,
    id_company int NOT NULL,
    name_user VARCHAR(100),
    img_user VARCHAR(225),
    email VARCHAR(225) NOT NULL UNIQUE,
    hash_pass VARCHAR(255) NOT NULL,
    number_phone VARCHAR(15),
    status_user BIT DEFAULT 1,
    create_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_role) REFERENCES roles(id_role),
    FOREIGN KEY (id_company) REFERENCES company(id_company)
);

CREATE TABLE category (
    id_category INT PRIMARY KEY AUTO_INCREMENT,
    id_company INT NOT NULL,
    name_category VARCHAR(225) NOT NULL,
    parent_id INT,
    thumbnail_url VARCHAR(225),
    slug VARCHAR(225),
    status BIT DEFAULT 1,
    UNIQUE (id_company, name_category),
    FOREIGN KEY (parent_id) REFERENCES category(id_category),
    FOREIGN KEY (id_company) REFERENCES company(id_company)
);

-- kho so...
CREATE TABLE gate (
    id_gate INT PRIMARY KEY AUTO_INCREMENT,
    id_company INT NOT NULL,
    name_gate VARCHAR(50) NOT NULL,
    position VARCHAR(50),
    status BIT DEFAULT 1,
    create_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_company) REFERENCES company(id_company)
);

CREATE TABLE products (
    id_product INT PRIMARY KEY AUTO_INCREMENT,
    id_category INT NOT NULL,
    name_product VARCHAR(225),
    decription VARCHAR(225),
    code_product VARCHAR(50),
    slug VARCHAR(225),
    thumbnail_url VARCHAR(225),
    price DECIMAL(15, 2) NOT NULL,
    status BIT DEFAULT 1,
    create_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_category) REFERENCES category(id_category)
);

CREATE TABLE img_product (
    id_img INT PRIMARY KEY AUTO_INCREMENT,
    id_product INT NOT NULL,
    name_img VARCHAR(225),
    position INT DEFAULT 0,
    FOREIGN KEY (id_product) REFERENCES products(id_product)
);

CREATE TABLE boxes (
    id_box INT PRIMARY KEY AUTO_INCREMENT,
    id_gate INT NOT NULL,
    name_box VARCHAR(225) NOT NULL,
    decreption VARCHAR(225),
    barcode VARCHAR(225) NOT NULL UNIQUE,
    price_boxs DECIMAL(15, 2) NOT NULL,
    status BIT DEFAULT 1,
    create_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_gate) REFERENCES gate(id_gate)
);

CREATE TABLE boxs_item(
    id_boxItem INT AUTO_INCREMENT PRIMARY KEY,
    id_box INT NOT NULL,
    id_product INT NOT NULL,
    price_boxs DECIMAL(15, 2) NOT NULL,
    quantity INT NOT NULL,
    FOREIGN KEY (id_box) REFERENCES boxes(id_box),
    FOREIGN KEY (id_product) REFERENCES products(id_product)
);

CREATE TABLE contact_partners(
    id_contact INT AUTO_INCREMENT PRIMARY KEY,
    users_contact varchar(50),
    company varchar(50),
    number_phone varchar(15),
    mail varchar(225),
    more varchar(225)
);

CREATE TABLE partners(
    id_partners INT AUTO_INCREMENT PRIMARY KEY,
    id_company INT NOT NULL,
    id_contact INT NOT NULL,
    decription varchar(225),
    role_partners varchar(50),
    address varchar(500),
    status bit DEFAULT 1,
    create_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_company) REFERENCES company(id_company)
    FOREIGN KEY (id_contact) REFERENCES contact_partners(id_contact)
);

CREATE TABLE stock_transactions(
    id_transaction INT AUTO_INCREMENT PRIMARY KEY,
    id_company INT NOT NULL,
    id_user INT NOT NULL,
    id_gate INT,
    id_partners INT,
    transaction_code VARCHAR(50) NOT NULL,
    transaction_type ENUM('IMPORT', 'EXPORT', 'TRANSFER') NOT NULL,
    decription VARCHAR(225),
    create_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_company) REFERENCES company(id_company),
    FOREIGN KEY (id_user) REFERENCES users(id_user),
    FOREIGN KEY (id_gate) REFERENCES gate(id_gate),
    FOREIGN KEY (id_partners) REFERENCES partners(id_partners)
);

CREATE TABLE stock_transaction_items(
    id_sti INT AUTO_INCREMENT PRIMARY KEY,
    id_transaction INT NOT NULL,
    id_box INT,
    id_product INT,
    quantity INT NOT NULL,
    price_box DECIMAL(15,2) NOT NULL,
    FOREIGN KEY (id_box) REFERENCES boxes(id_box),
    FOREIGN KEY (id_transaction) REFERENCES stock_transactions(id_transaction),
    FOREIGN KEY (id_product) REFERENCES products(id_product)
);