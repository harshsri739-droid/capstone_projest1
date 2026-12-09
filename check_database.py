import sqlite3

conn = sqlite3.connect("blinkit_sla.db")
cur = conn.cursor()

cur.execute("""
SELECT name
FROM sqlite_master
WHERE type = 'table'
ORDER BY name;
""")

print("Tables found:")
for table in cur.fetchall():
    print(table[0])

conn.close()