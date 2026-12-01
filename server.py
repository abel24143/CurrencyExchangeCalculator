from http.server import HTTPServer, BaseHTTPRequestHandler
import json
import subprocess
import math
from pathlib import Path
from urllib.parse import urlsplit


BASE_DIR = Path(__file__).resolve().parent


class CurrencyHandler(BaseHTTPRequestHandler):

    def send_json(self, status, data):
        response = json.dumps(data).encode()

        self.send_response(status)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(response)))
        self.end_headers()

        self.wfile.write(response)

    def do_GET(self):

        path = urlsplit(self.path).path

        if path == "/":
            html = (BASE_DIR / "index.html").read_bytes()

            self.send_response(200)
            self.send_header("Content-Type", "text/html")
            self.send_header("Content-Length", str(len(html)))
            self.end_headers()

            self.wfile.write(html)

        else:
            self.send_json(404, {"error": "Page not found"})

    def do_POST(self):

        path = urlsplit(self.path).path

        if path != "/convert":
            self.send_json(404, {"error": "Invalid endpoint"})
            return

        try:
            length = int(self.headers.get("Content-Length", 0))
            data = json.loads(self.rfile.read(length))

            amount = float(data["amount"])
            source = str(data["from"]).upper()
            target = str(data["to"]).upper()

            if not math.isfinite(amount) or amount <= 0:
                raise ValueError("Amount must be a positive number")

            if not all(c.isalpha() for c in source + target):
                raise ValueError("Invalid currency code")

            if len(source) != 3 or len(target) != 3:
                raise ValueError("Currency codes must have 3 letters")

            result = subprocess.run(
                [
                    "docker",
                    "run",
                    "--rm",
                    "currency-calculator:1.0",
                    str(amount),
                    source,
                    target
                ],
                capture_output=True,
                text=True,
                timeout=15
            )

            if result.returncode != 0:
                self.send_json(400, {"error": result.stderr.strip()})
                return

            self.send_json(200, {"result": result.stdout.strip()})

        except (ValueError, KeyError, TypeError, json.JSONDecodeError) as error:
            self.send_json(400, {"error": str(error)})

        except subprocess.TimeoutExpired:
            self.send_json(504, {"error": "Calculation timed out"})

        except Exception as error:
            self.send_json(500, {"error": str(error)})


server = HTTPServer(("127.0.0.1", 8000), CurrencyHandler)

print("Currency server running at http://localhost:8000")

server.serve_forever()