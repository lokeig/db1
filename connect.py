import pymysql

db_user = "ht26_2_1dl305_group_32"
db_password = "pasSWd_32"
db_name = db_user

db = None


def connect():
    global db
    if db is None:
        db = pymysql.connect(
            host='127.0.0.1',
            port=3307,
            user=db_user,
            password=db_password,
            database=db_name,
            connect_timeout=10
        )
    return db


def disconnect():
    db.commit()
    db.close()
