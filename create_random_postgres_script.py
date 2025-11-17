import psycopg2
from psycopg2 import sql
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def get_postgres_connection_code():
    """Return the PostgreSQL connection code as a string"""
    code = '''import psycopg2
from psycopg2 import sql

def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database using psycopg2
    
    Args:
        host (str): Database host
        database (str): Database name
        user (str): Username
        password (str): Password
        port (int): Port number (default 5432)
    
    Returns:
        connection: psycopg2 connection object
    """
    try:
        # Establish connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database!")
        return connection
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None

def main():
    # Example usage - replace these with your actual database credentials
    HOST = "localhost"  # or your database host
    DATABASE = "your_database_name"
    USER = "your_username"
    PASSWORD = "your_password"
    PORT = 5432  # default PostgreSQL port
    
    # Connect to the database
    conn = connect_to_postgres(HOST, DATABASE, USER, PASSWORD, PORT)
    
    if conn:
        # Create a cursor object
        cursor = conn.cursor()
        
        # Example: Execute a simple query
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        conn.close()
        print("Connection closed.")

if __name__ == "__main__":
    main()
'''
    return code

def main():
    # Generate a random filename
    random_filename = generate_random_filename()
    random_filepath = os.path.join("/workspace", random_filename)
    
    # Get the PostgreSQL connection code
    postgres_code = get_postgres_connection_code()
    
    # Write the code to the randomly named file
    with open(random_filepath, 'w') as file:
        file.write(postgres_code)
    
    print(f"PostgreSQL connection script saved to: {random_filepath}")

if __name__ == "__main__":
    main()