
import mysql.connector
import os

# Step 1: Get MySQL password securely
mysql_password = os.getenv("MYSQL_PASSWORD")

if not mysql_password:
    raise ValueError("MySQL password not found!")

# Step 2: Connect Python to MySQL
connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password=mysql_password,
    database="bank_customer_db",
    port=3306
)

# Step 3: Check connection
if connection.is_connected():
    print("Python connected to MySQL successfully!")

# Step 4: Create cursor
cursor = connection.cursor()

# Step 5: Display all tables
print("\nTables in database:")

cursor.execute("SHOW TABLES")

for table in cursor:
    print(table)

# Step 6: Count total customers
cursor.execute("SELECT COUNT(*) FROM bank_customers")

result = cursor.fetchone()

print("\nTotal customers:", result[0])

# Step 7: Display first 5 customers
cursor.execute("SELECT * FROM bank_customers LIMIT 5")

records = cursor.fetchall()

print("\nFirst 5 customer records:")

for row in records:
    print(row)

# Step 8: Close connection
cursor.close()
connection.close()

print("\nMySQL connection closed successfully!")
