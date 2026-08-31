import csv
import sqlite3
from itertools import islice


def load(path, db, batch_size=1000):
    conn = sqlite3.connect(db)
    with open(path, newline="") as fh:          # streamed, not materialized
        reader = csv.reader(fh)
        while True:
            batch = list(islice(reader, batch_size))
            if not batch:
                break
            conn.executemany("INSERT INTO t VALUES (?, ?)", batch)  # batched
        conn.commit()
    conn.close()
