
from os import getenv
from dotenv import load_dotenv
from mssql_python import connect

from app_py import SQL_CONNECTION_STRING

load_dotenv()
connection_string='SQL_CONNECTION_STRING'

conn = connect(getenv("Server=WINSRV25;Database=StackOverflow2013;Authentication=SqlPassword;UID=sa;PWD=skynet99$;",))

SQL_QUERY = """
SELECT TOP 10 * FROM dbo.Badges;
"""

cursor = conn.cursor()
cursor.execute(SQL_QUERY)

records = cursor.fetchall()

for r in records:
    print(f"{r.id}\t{r.name}")

