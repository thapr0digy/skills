import csv
import sqlite3


def load(path, db):
    conn = sqlite3.connect(db)
    rows = list(csv.reader(open(path)))  # loads entire file into memory
    for row in rows:                     # row-by-row insert
        conn.execute("INSERT INTO t VALUES (?, ?)", (row[0], row[1]))
        conn.commit()                    # commit per row
    conn.close()
