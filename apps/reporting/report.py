import os, csv
from datetime import datetime, timezone
from pathlib import Path
import mysql.connector

with mysql.connector.connect(host=os.environ['DB_HOST'], user=os.environ['DB_USER'], password=os.environ['DB_PASSWORD'], database=os.environ['DB_NAME']) as db:
    with db.cursor() as cur:
        cur.execute('SELECT COUNT(*), COALESCE(SUM(status="Active"),0) FROM students')
        total, active = cur.fetchone()
        cur.execute('SELECT course, COUNT(*) FROM students GROUP BY course ORDER BY course')
        courses = cur.fetchall()
folder = Path(os.environ.get('REPORT_DIR','reports'))
folder.mkdir(parents=True, exist_ok=True)
path = folder / ('report_' + datetime.now(timezone.utc).strftime('%Y%m%dT%H%M%S%fZ') + '.csv')
with path.open('w', newline='') as out:
    w = csv.writer(out)
    w.writerow(['metric','value'])
    w.writerows([('Total students',total),('Active students',active),('Inactive students',total-active)])
    w.writerows(courses)
print(path)
