import psycopg2
from psycopg2 import sql

def connect_to_postgres(host="localhost", database="your_database", user="your_username", password="your_password", port=5432):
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
        cursor.execute('SELECT version();')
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

# Example usage
if __name__ == "__main__":
    # Replace with your actual database credentials
    success = connect_to_postgres(
        host="localhost",      # your PostgreSQL server address
        database="your_database_name", 
        user="your_username", 
        password="your_password"
    )
    
    if success:
        print("Connection successful!")
    else:
        print("Connection failed!")
