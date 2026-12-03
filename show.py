import os
import connect
db = connect.connect()
cursor = db.cursor()

print("# Tables")

cursor.execute("SHOW TABLES")
for table, in cursor.fetchall():
    print(f"TABLE {table}:")
    cursor.execute(f"SELECT * FROM `{table}`")
    for row in cursor.fetchall():
        print(f"\t{row}")

print("# Procedures")

cursor.execute(f"SHOW PROCEDURE STATUS WHERE Db = '`{connect.db_name}`'")
for proc in cursor.fetchall():
    proc = proc[1]
    print(f"PROCEDURE {proc}")

connect.disconnect()
