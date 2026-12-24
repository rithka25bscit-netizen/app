#!/usr/bin/env python3
"""Lightweight Mealiva backend API backed by the Phase 11 SQLite schema."""

from http.server import BaseHTTPRequestHandler, HTTPServer
import json
from pathlib import Path
import sqlite3
import uuid
from datetime import datetime, timezone

ROOT = Path(__file__).resolve().parents[1]
SCHEMA_PATH = ROOT / "database" / "schema.sql"
DB_PATH = Path(__file__).resolve().parent / "mealiva.db"


def get_conn() -> sqlite3.Connection:
    conn = sqlite3.connect(DB_PATH)
    conn.row_factory = sqlite3.Row
    return conn


def init_db() -> None:
    with get_conn() as conn:
        conn.executescript(SCHEMA_PATH.read_text(encoding="utf-8"))


class MealivaHandler(BaseHTTPRequestHandler):
    def _send_json(self, status: int, payload: object) -> None:
        body = json.dumps(payload).encode("utf-8")
        self.send_response(status)
        self.send_header("Content-Type", "application/json")
        self.send_header("Access-Control-Allow-Origin", "*")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def _read_json(self) -> dict:
        length = int(self.headers.get("Content-Length", "0"))
        raw = self.rfile.read(length) if length > 0 else b"{}"
        return json.loads(raw.decode("utf-8"))

    def do_OPTIONS(self) -> None:
        self.send_response(204)
        self.send_header("Access-Control-Allow-Origin", "*")
        self.send_header("Access-Control-Allow-Methods", "GET, POST, PATCH, OPTIONS")
        self.send_header("Access-Control-Allow-Headers", "Content-Type")
        self.end_headers()

    def do_GET(self) -> None:
        if self.path == "/health":
            self._send_json(200, {"status": "ok", "database": str(DB_PATH.name)})
            return

        if self.path == "/meals":
            with get_conn() as conn:
                rows = conn.execute(
                    "SELECT id, donor_id, title, description, total_portions, "
                    "remaining_portions, dietary_tags, allergens, prepared_at, "
                    "pickup_by, area_label, status FROM meal_listings "
                    "WHERE status = 'Available' ORDER BY created_at DESC"
                ).fetchall()
            self._send_json(200, [dict(r) for r in rows])
            return

        self._send_json(404, {"error": "Not found"})

    def do_POST(self) -> None:
        data = self._read_json()
        now = datetime.now(timezone.utc).isoformat()

        if self.path == "/auth/register":
            user_id = f"usr_{uuid.uuid4().hex[:12]}"
            try:
                with get_conn() as conn:
                    conn.execute(
                        "INSERT INTO users (id, full_name, email, password_hash, "
                        "area_label, dietary_preferences, allergen_exclusions, "
                        "theme_mode, created_at, updated_at) "
                        "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
                        (
                            user_id,
                            data["full_name"],
                            data["email"].lower(),
                            data["password_hash"],
                            data["area_label"],
                            json.dumps(data.get("dietary_preferences", [])),
                            json.dumps(data.get("allergen_exclusions", [])),
                            data.get("theme_mode", "system"),
                            now,
                            now,
                        ),
                    )
                self._send_json(201, {"id": user_id, "email": data["email"].lower()})
            except sqlite3.IntegrityError:
                self._send_json(409, {"error": "Email already registered"})
            return

        if self.path == "/meals":
            meal_id = f"meal_{uuid.uuid4().hex[:12]}"
            with get_conn() as conn:
                conn.execute(
                    "INSERT INTO meal_listings (id, donor_id, title, description, "
                    "total_portions, remaining_portions, dietary_tags, allergens, "
                    "prepared_at, pickup_by, area_label, pickup_instructions, "
                    "status, created_at, updated_at) "
                    "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'Available', ?, ?)",
                    (
                        meal_id,
                        data["donor_id"],
                        data["title"],
                        data.get("description", ""),
                        int(data["total_portions"]),
                        int(data["total_portions"]),
                        json.dumps(data.get("dietary_tags", [])),
                        json.dumps(data.get("allergens", [])),
                        data["prepared_at"],
                        data["pickup_by"],
                        data["area_label"],
                        data.get("pickup_instructions", ""),
                        now,
                        now,
                    ),
                )
            self._send_json(201, {"id": meal_id, "status": "Available"})
            return

        self._send_json(404, {"error": "Not found"})


if __name__ == "__main__":
    init_db()
    server = HTTPServer(("127.0.0.1", 8081), MealivaHandler)
    print("Mealiva backend running on http://127.0.0.1:8081")
    server.serve_forever()
