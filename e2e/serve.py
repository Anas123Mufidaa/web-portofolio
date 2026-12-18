"""Serve the production directory locally with enough backlog for image-heavy pages."""
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from functools import partial
from sys import argv

ThreadingHTTPServer.request_queue_size = 128
handler = partial(SimpleHTTPRequestHandler, directory='build/jaspr')
with ThreadingHTTPServer(('127.0.0.1', int(argv[1])), handler) as server:
    server.serve_forever()
