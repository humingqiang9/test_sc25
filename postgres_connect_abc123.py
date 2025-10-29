#!/usr/bin/env python3
"""
A Python script to connect to PostgreSQL using psycopg2
"""

import psycopg2
from psycopg2 import sql
import os
from typing import Optional


def connect_to_postgres(
    host: str = "localhost",
    database: str = "postgres",
    user: str = "postgres",
    password: str = "password",
    port: int = 5432
) -> Optional[psycopg2.extensions.connection]:
    """
    Connect to PostgreSQL database using psycopg2
    
    Args:
        host: Database host
        database: Database name
        user: Database user
        password: Database password
        port: Database port
    
    Returns:
        Connection object if successful, None otherwise
    """
    try:
        # Establish the connection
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


def test_connection(conn: psycopg2.extensions.connection) -> bool:
    """
    Test the database connection by executing a simple query
    
    Args:
        conn: Active PostgreSQL connection
    
    Returns:
        True if test query succeeds, False otherwise
    """
    try:
        cursor = conn.cursor()
        cursor.execute('SELECT version();')
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        cursor.close()
        return True
        
    except psycopg2.Error as e:
        print(f"Error executing test query: {e}")
        return False


def main():
    """
    Main function to demonstrate PostgreSQL connection
    """
    print("Connecting to PostgreSQL database...")
    
    # You can set environment variables for security
    # Or pass actual values to the function
    conn = connect_to_postgres(
        host=os.getenv("DB_HOST", "localhost"),
        database=os.getenv("DB_NAME", "postgres"),
        user=os.getenv("DB_USER", "postgres"),
        password=os.getenv("DB_PASSWORD", "password"),
        port=int(os.getenv("DB_PORT", 5432))
    )
    
    if conn:
        # Test the connection
        if test_connection(conn):
            print("Connection test successful!")
        
        # Close the connection
        conn.close()
        print("Connection closed.")
    else:
        print("Failed to establish connection.")


if __name__ == "__main__":
    main()