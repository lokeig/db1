-- Task 0
ALTER TABLE Product
ADD CONSTRAINT check_stock CHECK (stock >= 0);

-- Test if check constraint is violated
UPDATE Product SET stock = stock - 1000 WHERE product_id = 1;


-- Task 1
SELECT product_id, title, stock FROM Product WHERE product_id IN (1, 2, 3);
SELECT * FROM Orders;
SELECT * FROM OrderedProduct;

-- Transaction A
-- Succeeds (COMMIT)
START TRANSACTION;

INSERT INTO Orders (person_id, payment_reference)
VALUES (1, 'PAY-001');

SET @oid = LAST_INSERT_ID();

INSERT INTO OrderedProduct (order_id, product_id, price, name, quantity)
SELECT @oid, product_id, price, title, 2 FROM Product WHERE product_id = 1;
INSERT INTO OrderedProduct (order_id, product_id, price, name, quantity)
SELECT @oid, product_id, price, title, 1 FROM Product WHERE product_id = 2;
INSERT INTO OrderedProduct (order_id, product_id, price, name, quantity)
SELECT @oid, product_id, price, title, 1 FROM Product WHERE product_id = 3;

UPDATE Product SET stock = stock - 2 WHERE product_id = 1;
UPDATE Product SET stock = stock - 1 WHERE product_id = 2;
UPDATE Product SET stock = stock - 1 WHERE product_id = 3;

COMMIT;


SELECT product_id, title, stock FROM Product WHERE product_id IN (1, 2, 3);
SELECT * FROM Orders;
SELECT * FROM OrderedProduct;


-- Transaction B
-- Fails (ROLLBACK)
START TRANSACTION;

INSERT INTO Orders (person_id, payment_reference)
VALUES (1, 'PAY-002');

SET @oid = LAST_INSERT_ID();

INSERT INTO OrderedProduct (order_id, product_id, price, name, quantity)
SELECT @oid, product_id, price, title, 1000 FROM Product WHERE product_id = 1;
INSERT INTO OrderedProduct (order_id, product_id, price, name, quantity)
SELECT @oid, product_id, price, title, 1 FROM Product WHERE product_id = 2;
INSERT INTO OrderedProduct (order_id, product_id, price, name, quantity)
SELECT @oid, product_id, price, title, 1 FROM Product WHERE product_id = 3;

UPDATE Product SET stock = stock - 1000 WHERE product_id = 1;  -- ERROR: check constraint violated
UPDATE Product SET stock = stock - 1 WHERE product_id = 2;
UPDATE Product SET stock = stock - 1 WHERE product_id = 3;

ROLLBACK;


SELECT product_id, title, stock FROM Product WHERE product_id IN (1, 2, 3);
SELECT * FROM Orders;
SELECT * FROM OrderedProduct;


-- Task 2
DELIMITER //

CREATE PROCEDURE make_order(
    IN customer_id INT,
    IN p1 INT, IN q1 INT,
    IN p2 INT, IN q2 INT,
    IN p3 INT, IN q3 INT
)
BEGIN
    -- On any error undo everything and pass the error on to the caller
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    INSERT INTO Orders (person_id, payment_reference)
    VALUES (customer_id, 'PAY-PROC');

    SET @oid = LAST_INSERT_ID();

    INSERT INTO OrderedProduct (order_id, product_id, price, name, quantity)
    SELECT @oid, product_id, price, title, q1 FROM Product WHERE product_id = p1;
    INSERT INTO OrderedProduct (order_id, product_id, price, name, quantity)
    SELECT @oid, product_id, price, title, q2 FROM Product WHERE product_id = p2;
    INSERT INTO OrderedProduct (order_id, product_id, price, name, quantity)
    SELECT @oid, product_id, price, title, q3 FROM Product WHERE product_id = p3;

    UPDATE Product SET stock = stock - q1 WHERE product_id = p1;
    UPDATE Product SET stock = stock - q2 WHERE product_id = p2;
    UPDATE Product SET stock = stock - q3 WHERE product_id = p3;

    COMMIT;
END //

DELIMITER ;


-- Should succeed
CALL make_order(1, 1, 2, 2, 1, 3, 1);

SELECT product_id, title, stock FROM Product WHERE product_id IN (1, 2, 3);
SELECT * FROM Orders;
SELECT * FROM OrderedProduct;

-- Should fail and roll back (quantity larger than stock)
CALL make_order(1, 1, 1000, 2, 1, 3, 1);

SELECT product_id, title, stock FROM Product WHERE product_id IN (1, 2, 3);
SELECT * FROM Orders;
SELECT * FROM OrderedProduct;
