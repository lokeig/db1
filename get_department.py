import connect
db = connect.connect()
cursor = db.cursor()

department_id = input("Department ID: ")

# find children
cursor.execute("""
    SELECT department_id, title FROM Department WHERE parent_id = %(id)s
""", {"id": department_id})

# it has children iff it is not a leaf
if cursor.rowcount > 0:

    for department_id, title in cursor:
        print(f"{title} (ID {department_id})")

else:
    # find products
    cursor.execute("""
        SELECT product_id, title, price, discount FROM Product WHERE department_id = %(id)s
    """, {"id": department_id})

    for product_id, title, base_price, discount in cursor:
        # apply discount
        price = base_price * (1 - discount)
        # format price
        kr = int(price // 100)
        oren = int(price % 100)
        print(f"{title} (ID {product_id}): {kr}.{oren} kr")


connect.disconnect()
