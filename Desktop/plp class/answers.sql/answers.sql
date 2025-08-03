import mysql.connector

# Connect to MySQL server 
conn = mysql.connector.connect(
    host="localhost",       
    user="root",   
    password="1234"  
)

cursor = conn.cursor()

# 1. Create a new database
cursor.execute("CREATE DATABASE salesDB")
print("Database 'salesDB' created successfully.")

# 2. Drop the 'demo' database
cursor.execute("DROP DATABASE demo")
print("Database 'demo' dropped successfully.")

# Cleanup
cursor.close()
conn.close()