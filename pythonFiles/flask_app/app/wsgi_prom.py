from flask import Flask, request, Response
from prometheus_client import Counter, generate_latest, REGISTRY
import prometheus_client

# ایجاد متریک‌ها
REQUEST_COUNTER = Counter('app_requests_total', 'Total app requests',labelnames=['method','path'])

app = Flask(__name__)

@app.route("/")
def hello():
    REQUEST_COUNTER.labels(method=request.method, path=request.path).inc()   
    return "Scrape Me"

@app.route("/metrics")
def metrics():
    return Response(prometheus_client.generate_latest(), 
                   mimetype="text/plain")  

@app.route("/test")
def test():
    REQUEST_COUNTER.inc()
    return "Test endpoint"

if __name__ == "__main__":
    app.run(host='0.0.0.0', port=5000, debug=True)