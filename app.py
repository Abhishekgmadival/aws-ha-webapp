
from flask import Flask, jsonify

app = Flask(__name__)

@app.route("/")
def home():
    return """
    <html>
    <head><title>AWS HA Application</title></head>
    <body style="font-family:Arial;text-align:center;padding:60px">
        <h1>AWS Highly Available Web Application</h1>
        <h2>Deployment Successful!</h2>
        <p>Running on EC2 Auto Scaling Group</p>
        <p>Application Port: 8080</p>
    </body>
    </html>
    """

@app.route("/health")
def health():
    return jsonify(status="healthy"), 200

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080)
