import pymysql
import connect


def state(cursor, title):
    print(f"\n{title}")
    queries = {
        "Product": "SELECT product_id, title, stock FROM Product WHERE product_id IN (1, 2, 3)",
        "Orders": "SELECT * FROM Orders",
        "OrderedProduct": "SELECT * FROM OrderedProduct",
    }
    for name, sql in queries.items():
        cursor.execute(sql)
        print(f"{name}: ")
        for row in cursor.fetchall():
            print("  ", row)


def make_order(db, cursor, person_id, payment_ref, items):
    try:
        db.begin()
        cursor.execute(
            "INSERT INTO Orders (person_id, payment_reference) VALUES (%s, %s)",
            (person_id, payment_ref),
        )
        order_id = cursor.lastrowid

        for product_id, qty in items:
            cursor.execute(
                "INSERT INTO OrderedProduct (order_id, product_id, price, name, quantity) "
                "SELECT %s, product_id, price, title, %s FROM Product WHERE product_id = %s",
                (order_id, qty, product_id),
            )

        for product_id, qty in items:
            cursor.execute(
                "UPDATE Product SET stock = stock - %s WHERE product_id = %s",
                (qty, product_id),
            )

        db.commit()
        print(f"{payment_ref}: COMMIT")

    except pymysql.Error as e:
        db.rollback()
        print(f"{payment_ref}: ROLLBACK ({e})")


def task0(db, cursor):
    print("\nTask 0")
    try:
        cursor.execute("ALTER TABLE Product ADD CONSTRAINT check_stock CHECK (stock >= 0)")
    except pymysql.Error as e:
        print("Constraint not added (probably exists already): ", e)

    try:
        cursor.execute("UPDATE Product SET stock = stock - 1000 WHERE product_id = 1")
        print("Constraint NOT violated (stock was large enough)")
    except pymysql.Error as e:
        print("Constraint violated as expected: ", e)

    finally:
        db.rollback()


def task1(db, cursor):
    print("\nTask 1")
    state(cursor, "Before")

    # Transaction A: succeeds
    make_order(db, cursor, 1, "PAY-001", [(1, 2), (2, 1), (3, 1)])
    state(cursor, "After A (committed)")

    # Transaction B: fails on check constraint
    make_order(db, cursor, 1, "PAY-002", [(1, 1000), (2, 1), (3, 1)])
    state(cursor, "After B (rolled back)")


def task2(db, cursor):
    print("\nTask 2")
    cursor.execute("DROP PROCEDURE IF EXISTS place_order")
    cursor.execute("""
        CREATE PROCEDURE make_order(
            IN customer_id INT,
            IN p1 INT, IN q1 INT,
            IN p2 INT, IN q2 INT,
            IN p3 INT, IN q3 INT
        )
        BEGIN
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
        END
    """)

    # Should succeed
    cursor.execute("CALL make_order(%s, %s, %s, %s, %s, %s, %s)", (1, 1, 2, 2, 1, 3, 1))
    state(cursor, "After successful procedure call")

    # Should fail and roll back
    try:
        cursor.execute("CALL make_order(%s, %s, %s, %s, %s, %s, %s)", (1, 1, 1000, 2, 1, 3, 1))
        print("Unexpected: call succeeded")
    except pymysql.Error as e:
        print("Procedure failed as expected: ", e)

    state(cursor, "After failed procedure call")


def main():
    db = None
    cursor = None

    try:
        db = connect.connect()
        cursor = db.cursor()

        task0(db, cursor)
        # task1(db, cursor)
        # task2(db, cursor)

    except pymysql.Error as e:
        if db:
            db.rollback()
        print("Database Error: ", e)

    finally:
        if cursor:
            cursor.close()
        if db:
            db.close()


if __name__ == "__main__":
    main()
