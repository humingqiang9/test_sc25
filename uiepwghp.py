import psycopg2
from psycopg2 import Error


def connect_to_postgresql(host, database, user, password, port=5432):
    """
    Connect to a PostgreSQL database and return the connection object.
    
    Args:
        host: Database host address
        database: Database name
        user: Username
        password: Password
        port: Port number (default 5432)
    
    Returns:
        psycopg2 connection object
    """
    try:
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        print("Successfully connected to PostgreSQL")
        return connection
    except Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        raise


def execute_query(connection, query):
    """
    Execute a SQL query and return results.
    
    Args:
        connection: psycopg2 connection object
        query: SQL query string
    
    Returns:
        Query results as a list of tuples
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        results = cursor.fetchall()
        cursor.close()
        return results
    except Error as e:
        print(f"Error executing query: {e}")
        raise


if __name__ == "__main__":
    # Database connection parameters
    # Replace these with your actual database credentials
    DB_CONFIG = {
        "host": "localhost",
        "database": "your_database",
        "user": "your_username",
        "password": "your_password",
        "port": 5432
    }
    
    # Connect to the database
    conn = connect_to_postgresql(**DB_CONFIG)
    
    if conn:
        try:
            # Example query
            results = execute_query(conn, "SELECT version();")
            print("PostgreSQL version:", results[0][0])
        finally:
            conn.close()
            print("Database connection closed")
