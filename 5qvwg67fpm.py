import mysql.connector
from mysql.connector import Error
import random
import string

def execute_select_query():
    """
    Connects to MySQL and executes a SELECT query
    """
    connection = None
    try:
        # Database connection parameters - these would need to be updated with actual values
        connection = mysql.connector.connect(
            host='localhost',          # Update with your MySQL host
            database='your_database',  # Update with your database name
            user='your_username',      # Update with your MySQL username
            password='your_password'   # Update with your MySQL password
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            # Example SELECT query - modify as needed
            select_query = "SELECT * FROM your_table LIMIT 10;"
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            print(f"Total number of rows: {cursor.rowcount}")
            print("Fetching each row:")
            
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

if __name__ == "__main__":
    execute_select_query()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Random filename generated: {random_filename}")