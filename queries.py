from itertools import repeat

import connect
db = connect.connect()
cursor = db.cursor()

EXPLAIN = False


def apply_explain(query):
    if EXPLAIN:
        return f"EXPLAIN {query}"
    else:
        return query


def format_res(res):
    if EXPLAIN:
        # cols = (x[0] for x in cursor.description)
        # return [dict(zip(cols, row)) for row in res]
        return [x[-3] for x in res]
    else:
        return res


def call_and_print(*args, **kwargs):
    def wrapper(f):
        if __name__ == '__main__':
            print(f(*args, **kwargs))
            print()
        return f
    return wrapper


@call_and_print()
def get_homepage_welcome():
    global desc
    query = """SELECT description FROM Department
            WHERE parent_id IS NULL"""

    query = apply_explain(query)
    cursor.execute(query)
    return format_res(cursor.fetchall())


@call_and_print()
def top_level_depts():
    query = """SELECT title, description, department_id FROM Department
            WHERE parent_id IN (SELECT department_id FROM Department WHERE parent_id IS NULL)"""

    query = apply_explain(query)
    cursor.execute(query)
    return format_res(cursor.fetchall())


@call_and_print()
def get_featured():
    query = """SELECT title, description, price, discount, tax, product_id FROM
            Product WHERE featured = 1"""

    query = apply_explain(query)
    cursor.execute(query)
    return format_res(cursor.fetchall())


@call_and_print(4)
def keyword_related(product):
    query = """SELECT product_id FROM KeyWords WHERE product_id != %(input)s AND word IN 
            (SELECT word FROM KeyWords WHERE product_id = %(input)s)"""

    query = apply_explain(query)
    cursor.execute(query, {"input": product})
    return format_res(cursor.fetchall())


@call_and_print(8)
def products_with_ratings(department):
    query = """SELECT title, description, price, AVG(stars) AS rating FROM Product
            LEFT JOIN Review ON Review.product_id = Product.product_id
            WHERE department_id = %(input)s
            GROUP BY Product.product_id"""

    query = apply_explain(query)
    cursor.execute(query, {"input": department})
    return format_res(cursor.fetchall())


@call_and_print()
def sort_by_sale_percent():
    query = """SELECT product_id FROM Product
            WHERE discount > 0
            ORDER BY discount DESC"""

    query = apply_explain(query)
    cursor.execute(query)
    return format_res(cursor.fetchall())


connect.disconnect()
