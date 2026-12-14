from flask import Flask, jsonify
from prometheus_client import Counter, generate_latest
from prometheus_client import CONTENT_TYPE_LATEST
from flask import Response

app = Flask(__name__)

# Request Counter
http_requests_total = Counter(
    "http_requests_total",
    "Total HTTP Requests"
)

http_errors_total = Counter(
    "http_errors_total",
    "Total HTTP Errors"
)

@app.route("/")
def home():
    http_requests_total.inc()
    return jsonify({
        "message": "SRE Demo App Running"
    })

@app.route("/health")
def health():
    return jsonify({
        "status": "UP"
    })

@app.route("/metrics")
def metrics():
    return Response(
        generate_latest(),
        mimetype=CONTENT_TYPE_LATEST
    )

@app.route("/error")
def error():
    http_errors_total.inc()
    return jsonify({
        "error":"Internal Server Error"
    }), 500

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
