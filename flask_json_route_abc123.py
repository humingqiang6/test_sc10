from flask import Flask, jsonify
import random
import string

app = Flask(__name__)

# Generate a random route name
random_route_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))

@app.route('/')
def home():
    return f"Flask app running! Visit /{random_route_name} to see JSON data."

@app.route(f'/{random_route_name}')
def json_data():
    # Return some sample JSON data
    data = {
        "message": "Hello, this is JSON data from Flask!",
        "status": "success",
        "data": {
            "id": 123,
            "name": "Sample Data",
            "values": [1, 2, 3, 4, 5],
            "nested": {
                "description": "This is nested data",
                "active": True
            }
        }
    }
    return jsonify(data)

if __name__ == '__main__':
    print(f"The JSON route is: /{random_route_name}")
    app.run(debug=True)