import connect
db = connect.connect()
cursor = db.cursor()


def sanitize(text):
    return f"`{str(text).replace('`', '``')}`"


def call_and_print(*args, **kwargs):
    def wrapper(f):
        print(f(*args, **kwargs))
        return f
    return wrapper


@call_and_print()
def get_homepage_welcome():
    query = """SELECT description FROM Department
            WHERE parent_id IS NULL"""
    cursor.execute(query)
    return cursor.fetchone()


@call_and_print()
def top_level_depts():
    query = """SELECT title, description, department_id FROM Department
            WHERE parent_id IN (
                SELECT department_id FROM DepartmentWHERE parent_id IS NULL
            )"""
    cursor.execute(query)
    return cursor.fetchall()


@call_and_print()
def get_featured():
    query = """SELECT title, description, price, discount, tax, product_id FROM
            Product WHERE featured IS TRUE"""
    cursor.execute(query)
    return cursor.fetchall()


@call_and_print(4)
def keyword_related(product):
    query = """SELECT product_id FROM KeyWords WHERE product_id != %(input)s AND word IN 
            (SELECT word FROM KeyWords WHERE product_id = %(input)s)"""
    cursor.execute(query, {"input": product})
    return cursor.fetchall()


@call_and_print(8)
def products_with_ratings(department):
    query = """SELECT title, description, price, AVG(stars) AS rating FROM Product
            LEFT JOIN Review ON Review.product_id = Product.product_id
            WHERE department_id = %(input)s
            GROUP BY Product.product_id"""
    cursor.execute(query, {"input": department})
    return cursor.fetchall()


@call_and_print()
def sort_by_sale_percent():
    query = """SELECT product_id FROM Product
            WHERE discount > 0
            ORDER BY discount DESC"""
    cursor.execute(query)
    return cursor.fetchall()


connect.disconnect()
