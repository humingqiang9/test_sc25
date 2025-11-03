#!/usr/bin/env python3
"""
MySQL SELECT Query Executor
This script connects to a MySQL database and executes a SELECT query.
"""

import mysql.connector
from mysql.connector import Error
import os
from typing import List, Tuple, Optional


def execute_select_query(
    host: str,
    database: str, 
    username: str,
    password: str,
    query: str
) -> Optional[List[Tuple]]:
    """
    Executes a SELECT query on a MySQL database.
    
    Args:
        host: MySQL server host
        database: Database name
        username: Database username
        password: Database password
        query: SELECT query to execute
    
    Returns:
        List of tuples containing query results or None if error occurred
    """
    connection = None
    cursor = None
    try:
        # Establish connection to MySQL
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=username,
            password=password
        )
        
        if connection.is_connected():
            print(f"Successfully connected to MySQL database: {database}")
            
            # Create cursor object
            cursor = connection.cursor()
            
            # Execute the SELECT query
            cursor.execute(query)
            
            # Fetch all results
            records = cursor.fetchall()
            
            # Get column names
            column_names = [desc[0] for desc in cursor.description]
            print(f"Column names: {column_names}")
            
            print(f"Total number of rows: {len(records)}")
            
            # Print results
            for row in records:
                print(row)
                
            return records
            
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        return None
        
    finally:
        # Close connections
        if cursor:
            cursor.close()
        if connection and connection.is_connected():
            connection.close()
            print("MySQL connection is closed")


def main():
    """Main function to demonstrate the MySQL SELECT query execution"""
    
    # Get database credentials from environment variables or use defaults
    db_host = os.getenv('DB_HOST', 'localhost')
    db_name = os.getenv('DB_NAME', 'testdb')
    db_user = os.getenv('DB_USER', 'root')
    db_password = os.getenv('DB_PASSWORD', 'password')
    
    # Example SELECT query
    select_query = "SELECT * FROM users LIMIT 10;"  # Replace with your actual table
    
    print("Executing MySQL SELECT query...")
    print(f"Host: {db_host}, Database: {db_name}, User: {db_user}")
    print(f"Query: {select_query}")
    
    # Execute the query
    results = execute_select_query(
        host=db_host,
        database=db_name,
        username=db_user,
        password=db_password,
        query=select_query
    )
    
    if results:
        print(f"\nQuery executed successfully. Retrieved {len(results)} rows.")
    else:
        print("\nQuery execution failed.")


if __name__ == "__main__":
    main()