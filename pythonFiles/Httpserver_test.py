import http.server
from prometheus_client import *

REQUEST = Counter('test_request_total','Total Get Request from server')
class MyHandler(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
        REQUEST.inc()
        self.send_response(200)
        self.end_headers()
        self.wfile.write(b"TEST")


if __name__=="__main__":
    start_http_server(5001)
    server = http.server.HTTPServer(('0.0.0.0',5000),MyHandler)
    server.serve_forever()