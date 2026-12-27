"""Shared demo board. One SQLite file, no student names or phone numbers."""
import sqlite3
import time
from contextlib import contextmanager
from pathlib import Path

DB = Path(__file__).parent / "data" / "pulse.sqlite3"
LEAK = "Leaking tap"
OPTIONS = {
    "Water filter": [LEAK, "No drinking water", "Damaged dispenser"],
    "Washroom": [LEAK, "No water supply", "Cleaning needed"],
}

@contextmanager
def connection():
    db = sqlite3.connect(DB, timeout=5)
    db.row_factory = sqlite3.Row
    try:
        with db:
            yield db
    finally:
        db.close()


def setup():
    with connection() as db:
        db.executescript("""
        CREATE TABLE IF NOT EXISTS issues (
            id INTEGER PRIMARY KEY, place TEXT, kind TEXT, rate REAL,
            opened REAL, fixed REAL, reporter TEXT);
        CREATE UNIQUE INDEX IF NOT EXISTS one_open
            ON issues(place, kind) WHERE fixed IS NULL;
        CREATE TABLE IF NOT EXISTS votes (
            issue INTEGER, visitor TEXT, PRIMARY KEY(issue, visitor));
        """)


def report(place, kind, rate, visitor):
    if kind == LEAK and not 0.01 <= rate <= 30:
        raise ValueError("Check the flow rate.")
    with connection() as db:
        result = db.execute("""INSERT OR IGNORE INTO issues
            (place,kind,rate,opened,reporter) VALUES (?,?,?,?,?)""",
            (place, kind, rate if kind == LEAK else 0, time.time(), visitor))
        return result.rowcount == 1


def confirm(number, visitor):
    with connection() as db:
        result = db.execute("""INSERT OR IGNORE INTO votes
            SELECT id, ? FROM issues WHERE id=? AND fixed IS NULL AND reporter<>?""",
            (visitor, number, visitor))
        return result.rowcount == 1


def resolve(number):
    with connection() as db:
        db.execute("UPDATE issues SET fixed=? WHERE id=? AND fixed IS NULL",
                   (time.time(), number))


def read_all(visitor):
    with connection() as db:
        rows = db.execute("""SELECT i.*, COUNT(v.visitor) AS votes,
            (i.reporter=? OR COUNT(CASE WHEN v.visitor=? THEN 1 END)>0) AS seen
            FROM issues i LEFT JOIN votes v ON i.id=v.issue
            GROUP BY i.id ORDER BY i.id DESC""", (visitor, visitor))
        return [dict(row) for row in rows]


def minutes(row):
    end = row["fixed"] if row["fixed"] is not None else time.time()
    return max(0, (end-row["opened"])/60)


def priority(row):
    # Loss of water or an active leak gets immediate attention.
    if row["kind"] in (LEAK, "No water supply", "No drinking water"):
        return "High"
    if row["votes"] >= 3 or minutes(row) >= 60:
        return "High"
    return "Normal"
