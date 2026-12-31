"""Load the sample data and print the result of each query."""
import sqlite3
from pathlib import Path

db = sqlite3.connect(":memory:")
db.executescript(Path("data.sql").read_text())
for block in Path("queries.sql").read_text().split("\n\n"):
    cur = db.execute(block)
    print("\n" + block.splitlines()[0].lstrip("- "))
    print("  " + " | ".join(d[0] for d in cur.description))
    for row in cur:
        print("  " + " | ".join(str(v) for v in row))
