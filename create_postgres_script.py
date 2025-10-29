import psycopg2
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def create_postgres_connection_script():
    """Create a Python script to connect to PostgreSQL with a random filename"""
    
    # PostgreSQL connection script content
    script_content = '''import psycopg2

def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database using psycopg2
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
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"Connected to PostgreSQL database!")
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        connection.close()
        
        return True
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return False

# Example usage (replace with your actual database credentials)
if __name__ == "__main__":
    # Connection parameters (replace these with your actual values)
    HOST = "localhost"  # or your PostgreSQL server address
    DATABASE = "your_database_name"
    USER = "your_username"
    PASSWORD = "your_password"
    PORT = 5432  # default PostgreSQL port
    
    # Connect to the database
    success = connect_to_postgres(HOST, DATABASE, USER, PASSWORD, PORT)
    
    if success:
        print("Database connection successful!")
    else:
        print("Failed to connect to database.")
'''
    
    # Generate random filename
    random_filename = generate_random_filename()
    print(f"Creating PostgreSQL connection script: {random_filename}")
    
    # Write the script content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Successfully created {random_filename} with PostgreSQL connection code.")
    return random_filename

if __name__ == "__main__":
    create_postgres_connection_script()