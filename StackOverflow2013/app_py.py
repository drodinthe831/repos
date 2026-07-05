
from os import getenv
from dotenv import load_dotenv
from mssql_python import connect

load_dotenv()
conn = connect(getenv('SQL_CONNECTION_STRING')) 

SQL_CONNECTION_STRING="Server=WINSRV25;Database=StackOverflow2013;Encrypt=False;TrustServerCertificate=False;Authentication=SqlPassword;User ID=sa;Password=Skynet99$;"

SQL_QUERY="""
SELECT TOP 10 * FROM dbo.badges;
"""

cursor = conn.cursor()
cursor.execute(SQL_QUERY)

records = cursor.fetchall()

for r in records:
    print(f"{r.id}\t{r.name}")

