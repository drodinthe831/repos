from mssql_python import connect

connection =connect("SERVER=WINSRV25;DATABASE=StackOverflow2013;UID=sa;PWD=skynet99$;Encrypt=no")
cursor = connection.cursor()

cursor.execute("SELECT TOP 10 * FROM dbo.Badges")
rows = cursor.fetchall()

for row in rows:
    print(row)

connection.close()
