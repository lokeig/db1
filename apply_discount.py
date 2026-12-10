import connect
db = connect.connect()
cursor = db.cursor()

product_id = input("Product ID: ")

# find product
cursor.execute("""
    SELECT title, discount FROM Product WHERE product_id = %(id)s
""", {"id": product_id})

product = cursor.fetchone()
# check if product was found
if product is None:
    print("Invalid product ID!")
    connect.disconnect()
    exit(1)

title, discount = product
# discount stored between 0-1 but viewed as percentage
discount_percent = int(discount * 100)
print(f"{title}: {discount_percent}% off")

try:
    discount_percent = int(input("New discount (%): "))
    # could also be made an sql constraint
    if not 0 <= discount_percent <= 100:
        raise ValueError
except ValueError:
    print("Invalid discount!")
    connect.disconnect()
    exit(1)

# discount stored between 0-1 but inputted as percentage
discount = discount_percent / 100
cursor.execute("""
    UPDATE Product SET discount = %(discount)s WHERE product_id = %(id)s
""", {"id": product_id, "discount": discount})

connect.disconnect()
