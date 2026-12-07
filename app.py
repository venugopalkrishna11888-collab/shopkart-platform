from flask import Flask
app = Flask(__name__)
@app.route("/")
def home():
    return "Hello shopkart is running!"
@app.route("/health")
def health():
    return "OK"
@app.route("/products")
def products():
    return {"products":["laptop","mobile","headphones"]}
app.run(host="0.0.0.0",port=5000)