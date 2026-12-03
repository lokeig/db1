import pymysql
from sshtunnel import SSHTunnelForwarder
import getpass

# Get SSH username and password (Studium username and password)
ssh_username = "looh8459"
ssh_password = getpass.getpass("Enter your SSH password: ")

db_user = "ht26_2_1dl305_group_32"
db_password = "pasSWd_32"

# Set SSH tunnel
tunnel = SSHTunnelForwarder(
    ('fries.it.uu.se', 22),  #port = 22
    ssh_username=ssh_username,
    ssh_password=ssh_password,
    remote_bind_address=('127.0.0.1', 3306)
)

# Start SSH tunnel
tunnel.start()

# Connect to MySQL database
mydb = pymysql.connect(
    host='127.0.0.1',
    user=db_user,
    password=db_password,
    port=tunnel.local_bind_port,
    db=db_user
)

# Excute MySQL statements
mycursor = mydb.cursor()
def execute_file(filename, delimiter=";"):
    with open(filename, "r", encoding="utf-8") as file:
        text = file.read()
        for statement in text.split(delimiter):
            if statement.strip():
                print(statement, end="")
                mycursor.execute(statement)

execute_file("init.sql")
execute_file("declare_functions.sql", "-- split")
execute_file("populate.sql")

mycursor.execute("SHOW TABLES")

print("\n")
def print_table(name):
    mycursor.execute(f"SELECT * FROM `{name}`")
    print(name)
    for x in mycursor.fetchall():
        print(x)

for x in mycursor.fetchall():
    print_table(x[0])

# Close MySQL and SSH connections
mydb.close()
tunnel.stop()
