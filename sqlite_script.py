import sqlite3
import random
import string

def create_random_table_name():
    """Generate a random table name"""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(10))

def create_sqlite_table():
    # Connect to SQLite database (or create it if it doesn't exist)
    conn = sqlite3.connect('example.db')
    
    # Create a cursor object
    cursor = conn.cursor()
    
    # Generate a random table name
    table_name = create_random_table_name()
    
    # Create a sample table with id, name, and email columns
    create_table_query = f'''
    CREATE TABLE IF NOT EXISTS {table_name} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT UNIQUE,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    )
    '''
    
    # Execute the query to create the table
    cursor.execute(create_table_query)
    
    # Commit the changes
    conn.commit()
    
    print(f"Table '{table_name}' created successfully!")
    
    # Close the connection
    conn.close()

if __name__ == "__main__":
    create_sqlite_table()