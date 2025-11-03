import sqlite3

def create_table():
    conn = sqlite3.connect('example.db')
    cursor = conn.cursor()
    
    # Create table
    cursor.execute('''CREATE TABLE IF NOT EXISTS example_table (
        id INTEGER PRIMARY KEY, name TEXT NOT NULL, age INTEGER, email TEXT UNIQUE
    )''')
    
    conn.commit()
    conn.close()

if __name__ == '__main__':
    create_table()
    print('Table example_table created successfully.')
