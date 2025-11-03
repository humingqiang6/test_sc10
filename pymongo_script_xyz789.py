#!/usr/bin/env python3
"""
A Python script using PyMongo to insert a document into MongoDB
"""

from pymongo import MongoClient
import random
import string

def generate_random_document():
    """Generate a random document to insert into MongoDB"""
    random_id = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    document = {
        "item_name": f"Item_{random_id}",
        "quantity": random.randint(1, 50),
        "category": random.choice(["electronics", "books", "clothing", "food"]),
        "price": round(random.uniform(5.0, 100.0), 2),
        "in_stock": random.choice([True, False])
    }
    return document

def insert_document():
    """Connect to MongoDB and insert a document"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally on default port)
        client = MongoClient('mongodb://localhost:27017/')
        
        # Access database and collection
        db = client['sample_database']
        collection = db['products']
        
        # Generate and insert a random document
        document = generate_random_document()
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        print(f"Inserted document: {document}")
        
        # Close the connection
        client.close()
        
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    insert_document()