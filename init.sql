SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS OrderedProduct;
DROP TABLE IF EXISTS Review;
DROP TABLE IF EXISTS KeyWords;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Product;
DROP TABLE IF EXISTS Department;
DROP TABLE IF EXISTS User;

SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE Department(
    department_id INT NOT NULL AUTO_INCREMENT,
    parent_id INT,
    logo VARCHAR(256) NOT NULL,
    description VARCHAR(256) NOT NULL,
    title VARCHAR(64) NOT NULL,
    PRIMARY KEY (department_id),
    FOREIGN KEY (parent_id) REFERENCES Department(department_id)
);

CREATE TABLE Product(
    product_id INT NOT NULL AUTO_INCREMENT,
    department_id INT NOT NULL,
    tax FLOAT NOT NULL,
    price INT NOT NULL,
    featured BOOLEAN NOT NULL DEFAULT FALSE,
    description VARCHAR(4096) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    discount FLOAT NOT NULL DEFAULT 0,
    title VARCHAR(64) NOT NULL,
    PRIMARY KEY (product_id),
    FOREIGN KEY (department_id) REFERENCES Department(department_id)
);

CREATE TABLE KeyWords(
    product_id INT NOT NULL, 
    word VARCHAR(32) NOT NULL,
    PRIMARY KEY (product_id, word),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

CREATE TABLE User(
    person_id INT NOT NULL, 
    address VARCHAR(64) NOT NULL,
    first_name VARCHAR(32) NOT NULL,
    last_name VARCHAR(32) NOT NULL,
    middle_name VARCHAR(32),
    subscribed_to_newsletter BOOLEAN NOT NULL,
    password VARCHAR(64) NOT NULL,
    phone_number VARCHAR(16) NOT NULL,
    email_address VARCHAR(64) NOT NULL,
    PRIMARY KEY (person_id)
);

CREATE TABLE Review(
    person_id INT NOT NULL,
    product_id INT NOT NULL,
    text VARCHAR(4096) NOT NULL,
    stars INT NOT NULL,
    PRIMARY KEY (person_id, product_id),
    FOREIGN KEY (person_id) REFERENCES User(person_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

CREATE TABLE Orders(
    order_id INT NOT NULL AUTO_INCREMENT,
    person_id INT NOT NULL,
    date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    date_of_last_change DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status ENUM('new', 'open', 'dispatched') DEFAULT 'new',
    tracking_number INT ,
    payment_reference VARCHAR(64) NOT NULL,
    PRIMARY KEY (order_id),
    FOREIGN KEY (person_id) REFERENCES User(person_id)
);

CREATE TABLE OrderedProduct(
    ordered_product_id INT NOT NULL AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT,
    price INT NOT NULL,
    name VARCHAR(64) NOT NULL,
    quantity INT NOT NULL,
    PRIMARY KEY (ordered_product_id),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);