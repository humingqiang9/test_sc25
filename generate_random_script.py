import random
import string
import os

# PyMongo script content
pymongo_script = '''import pymongo
import random
import string

# Connect to MongoDB (assuming local MongoDB instance)
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Create a random database name
db_name = "test_db_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
database = client[db_name]

# Create a random collection name
collection_name = "test_collection_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=6))
collection = database[collection_name]

# Create a document to insert with random data
document = {
    "name": "Test Document",
    "value": random.randint(1, 100),
    "description": "This is a randomly generated test document",
    "timestamp": pymongo.datetime.datetime.now(),
    "random_id": ''.join(random.choices(string.ascii_letters + string.digits, k=10))
}

# Insert the document
result = collection.insert_one(document)

print(f"Document inserted with ID: {result.inserted_id}")
print(f"Database: {db_name}")
print(f"Collection: {collection_name}")

# Verify the document was inserted
retrieved_doc = collection.find_one({"_id": result.inserted_id})
print(f"Retrieved document: {retrieved_doc}")

# Close the connection
client.close()
'''

# Generate a random filename
random_filename = "pymongo_insert_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".py"

# Write the script to the randomly named file
with open(random_filename, 'w') as file:
    file.write(pymongo_script)

print(f"PyMongo script saved to: {random_filename}")