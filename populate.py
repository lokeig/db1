import connect
db = connect.connect()
cursor = db.cursor()


def execute_file(filename, delimiter=";"):
    with open(filename, "r", encoding="utf-8") as file:
        text = file.read()
        for statement in text.split(delimiter):
            if statement.strip():
                print(statement, end="")
                cursor.execute(statement)
    print()


execute_file("init.sql")
execute_file("populate.sql")
execute_file("add_index.sql")

connect.disconnect()
