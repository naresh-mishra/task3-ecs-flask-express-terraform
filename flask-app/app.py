from flask import Flask, jsonify

app = Flask(__name__)

@app.route("/api")
def home():
    return jsonify({"message": "Flask backend is running"})

@app.route("/api/health")
def health():
    return jsonify({
        "status": "healthy",
        "service": "flask"
    })

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)