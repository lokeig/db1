INSERT INTO Department (parent_id, logo, description, title) 
    VALUES (
        NULL, 
        "altonline.com/images/logo", 
        "Welcome to the homepage", 
        "Homepage"
    );

SET @root_id = LAST_INSERT_ID();

-- ELECTRONICS

INSERT INTO Department (parent_id, logo, description, title)
    VALUES (
        @root_id,
        "altonline.com/images/electronics", 
        "This is the electronic store", 
        "Electronics"
    );

SET @electronics = LAST_INSERT_ID();

INSERT INTO Department (parent_id, logo, description, title)
    VALUES (
        @electronics,
        "altonline.com/images/phones",
        "This is the phone store",
        "Phones"
    );

SET @phones = LAST_INSERT_ID();

INSERT INTO Department (parent_id, logo, description, title)
    VALUES (
        @electronics,
        "altonline.com/images/laptops",
        "This is the laptop store",
        "Laptop"
    );

SET @laptops = LAST_INSERT_ID();

INSERT INTO Department (parent_id, logo, description, title)
    VALUES (
        @electronics,
        "altonline.com/images/PC",
        "This is the PC store",
        "PCs"
    );

SET @pcs = LAST_INSERT_ID();

-- BOOKS

INSERT INTO Department (parent_id, logo, description, title)
    VALUES (
        @root_id,
        "altonline.com/images/books",
        "This is the book store",
        "Books"
    );

SET @books = LAST_INSERT_ID();

INSERT INTO Department (parent_id, logo, description, title)
    VALUES (
        @books,
        "altonline.com/images/horror_books",
        "This is the horror books store",
        "Horror Books"
    );

SET @horror_books = LAST_INSERT_ID();

INSERT INTO Department (parent_id, logo, description, title)
    VALUES (
        @books,
        "altonline.com/images/fantasy_books",
        "This is the fantasy book store",
        "Fantasy Books"
    );

SET @fantasy_books = LAST_INSERT_ID();

INSERT INTO Department (parent_id, logo, description, title)
    VALUES (
        @books,
        "altonline.com/images/science_fiction_books",
        "This is the science fiction book store",
        "Science Fiction Books"
    );

SET @science_fiction_books = LAST_INSERT_ID();


-- Populate

INSERT INTO Product (department_id, tax, price, description, title)
    VALUES(
        @phones,
        0.25,
        1200000,
        "This is the iPhone 3s",
        "iPhone 3s"
    );

INSERT INTO Product (department_id, tax, price, description, title)
    VALUES(
        @phones,
        0.25,
        1400050,
        "This is the iPhone 4s",
        "iPhone 4s"
    );

INSERT INTO Product (department_id, tax, price, description, title)
    VALUES(
        @laptops,
        0.25,
        15000,
        "Super slow laptop",
        "Grandmas Laptop"
    );

INSERT INTO Product (department_id, tax, price, description, title)
    VALUES(
        @laptops,
        0.25,
        150000,
        "Just an average laptop",
        "Average Joes Laptop"
    );

INSERT INTO Product (department_id, tax, price, description, title)
    VALUES(
        @laptops,
        0.25,
        1500000,
        "Super laptop",
        "Ultra fast premium laptop"
    );

INSERT INTO Product (department_id, tax, price, description, title)
    VALUES(
        @pcs,
        0.25,
        8000000,
        "64GB Ram GIGA PC",
        "Ultra fast premium GIGA PC"
    );

INSERT INTO Product (department_id, tax, price, description, title)
    VALUES(
        @pcs,
        0.25,
        8000000,
        "2MB Ram PC for spaceship",
        "Spaceship PC (NASA)"
    );

INSERT INTO Product (department_id, tax, price, description, title)
    VALUES(
        @horror_books,
        0.25,
        25000,
        "The monsters are attacking, this will rock your socks off",
        "Monster Attack"
    );

INSERT INTO Product (department_id, tax, price, description, title)
    VALUES(
        @fantasy_books,
        0.25,
        35000,
        "Can this mighty knight win against this fierce dragon?",
        "Knight vs Dragon"
    );

INSERT INTO Product (department_id, tax, price, description, title)
    VALUES(
        @science_fiction_books,
        0.25,
        45000,
        "A spaceship is heading towards the moon, can it land?",
        "The last moon landing"
    );

