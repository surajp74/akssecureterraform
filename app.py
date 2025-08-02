from flask import Flask
import os

app = Flask(__name__)

@app.route('/')
def index():
    secret_value = "Secret Not Found"
    try:
        with open('/mnt/secrets-store/DB-PASSWORD', 'r') as file:
            secret_value = file.read()
    except Exception as e:
        secret_value = str(e)

    return f"Hello from AKS! Secret: {secret_value}"

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
