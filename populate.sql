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


-- PRODUCTS

INSERT INTO Product (department_id, tax, price, stock, description, title)
    VALUES(
        @phones,
        0.25,
        1200000,
        10,
        "This is the iPhone 3s",
        "iPhone 3s"
    );

INSERT INTO Product (department_id, tax, price, stock, description, title)
    VALUES(
        @phones,
        0.25,
        1400050,
        10,
        "This is the iPhone 4s",
        "iPhone 4s"
    );

INSERT INTO Product (department_id, tax, price, stock, description, title, featured)
    VALUES(
        @laptops,
        0.25,
        15000,
        10,
        "Super slow laptop",
        "Grandmas Laptop",
        True
    );

INSERT INTO Product (department_id, tax, price, stock, description, title, discount)
    VALUES(
        @laptops,
        0.25,
        150000,
        10,
        "Just an average laptop",
        "Average Joes Laptop",
        0.02
    );

INSERT INTO Product (department_id, tax, price, stock, description, title)
    VALUES(
        @laptops,
        0.25,
        1500000,
        10,
        "Super laptop",
        "Ultra fast premium laptop"
    );
SET @super_laptop = LAST_INSERT_ID();

INSERT INTO Product (department_id, tax, price, stock, description, title)
    VALUES(
        @pcs,
        0.25,
        8000000,
        10,
        "64GB Ram GIGA PC",
        "Ultra fast premium GIGA PC"
    );
SET @giga_pc = LAST_INSERT_ID();

INSERT INTO Product (department_id, tax, price, stock, description, title, featured)
    VALUES(
        @pcs,
        0.25,
        8000000,
        10,
        "2MB Ram PC for spaceship",
        "Spaceship PC (NASA)",
        True
    );

INSERT INTO Product (department_id, tax, price, stock, description, title, discount)
    VALUES(
        @horror_books,
        0.25,
        25000,
        10,
        "The monsters are attacking, this will rock your socks off",
        "Monster Attack",
        0.3
    );

INSERT INTO Product (department_id, tax, price, stock, description, title, featured)
    VALUES(
        @fantasy_books,
        0.25,
        35000,
        10,
        "Can this mighty knight win against this fierce dragon?",
        "Knight vs Dragon",
        True
    );
SET @dragon_book = LAST_INSERT_ID();

INSERT INTO Product (department_id, tax, price, stock, description, title, discount)
    VALUES(
        @science_fiction_books,
        0.25,
        45000,
        10,
        "A spaceship is heading towards the moon, can it land?",
        "The last moon landing",
        0.5
    );

-- USERS

INSERT INTO User (address, first_name, last_name, middle_name, subscribed_to_newsletter, password, phone_number, email_address)
    VALUES(
        "road street 5, City",
        "Alice",
        "Doom",
        "of",
        False,
        "1234",
        "+00 12 345 67 89",
        "alice@domain.com"
    );
SET @alice = LAST_INSERT_ID();

INSERT INTO User (address, first_name, last_name, middle_name, subscribed_to_newsletter, password, phone_number, email_address)
    VALUES(
        "road street 11, City",
        "Bob",
        "Destroyer",
        "the",
        True,
        "4321",
        "+00 98 765 43 21",
        "bob@domain.com"
    );
SET @bob = LAST_INSERT_ID();

-- REVIEWS

INSERT INTO Review (person_id, product_id, text, stars)
    VALUES(
        @alice,
        @dragon_book,
        "I wish I was a knight that could slay a dragon",
        5
    );


INSERT INTO Review (person_id, product_id, text, stars)
    VALUES(
        @bob,
        @dragon_book,
        "I wish I was a dragon and someone would slay me",
        2
    );

-- ORDER

INSERT INTO Orders (person_id, status, tracking_number, payment_reference)
    VALUES (
        @bob,
        "open",
        1337,
        "this_is_a_payment_reference_with_a_length_of_64_characters_yayyy"
    );
SET @order = LAST_INSERT_ID();

INSERT INTO OrderedProduct (order_id, product_id, price, name, quantity)
    VALUES(
        @order,
        @giga_pc,
        10000000,
        "Ultra fast premium GIGA PC",
        1
    );

INSERT INTO OrderedProduct (order_id, product_id, price, name, quantity)
    VALUES(
        @order,
        @super_laptop,
        187500,
        "Ultra fast premium laptop currently half price!!",
        1
    );

INSERT INTO OrderedProduct (order_id, product_id, price, name, quantity)
    VALUES(
        @order,
        NULL,
        10000,
        "This item will be removed in 5 days don't miss out!!!!",
        7
    );

-- KEYWORDS

INSERT INTO KeyWords (product_id, word)
    VALUES(
        4,
        "good"
    );
INSERT INTO KeyWords (product_id, word)
    VALUES(
        4,
        "notbad"
    );
INSERT INTO KeyWords (product_id, word)
    VALUES(
        5,
        "good"
    );
INSERT INTO KeyWords (product_id, word)
    VALUES(
        6,
        "evil"
    );
INSERT INTO KeyWords (product_id, word)
    VALUES(
        7,
        "notbad"
    );
INSERT INTO KeyWords (product_id, word)
    VALUES(
        7,
        "evil"
    );
INSERT INTO KeyWords (product_id, word)
    VALUES(
        8,
        "evil"
    );
