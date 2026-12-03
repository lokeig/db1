import os
import connect
db = connect.connect()
cursor = db.cursor()

cursor.execute("SET FOREIGN_KEY_CHECKS = 0")

cursor.execute("SHOW TABLES")
for table, in cursor.fetchall():
    print(f"DROP TABLE {table}")
    cursor.execute(f"DROP TABLE `{table}`")


cursor.execute(f"SHOW PROCEDURE STATUS WHERE Db = '`{connect.db_name}`'")
for proc in cursor.fetchall():
    proc = proc[1]
    print(f"DROP PROCEDURE {proc}")
    cursor.execute(f"DROP PROCEDURE `{proc}`")


cursor.execute("SET FOREIGN_KEY_CHECKS = 1")

connect.disconnect()
