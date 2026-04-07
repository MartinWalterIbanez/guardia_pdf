import os

import pyodbc

SERVER = os.getenv("SIPS_SQL_SERVER", "YOUR_SERVER")
DATABASE = os.getenv("SIPS_SQL_DATABASE", "SIntegralH")
USER = os.getenv("SIPS_SQL_USER", "YOUR_USER")
PASSWORD = os.getenv("SIPS_SQL_PASSWORD", "YOUR_PASSWORD")
SQL_DRIVER = os.getenv("SIPS_SQL_DRIVER", "ODBC Driver 17 for SQL Server")

conn = pyodbc.connect(
    f"DRIVER={{{SQL_DRIVER}}};"
    f"SERVER={SERVER};"
    f"DATABASE={DATABASE};"
    f"UID={USER};"
    f"PWD={PASSWORD};"
)

cursor_sqlserver = conn.cursor()

cursor_sqlserver.execute("""
    SELECT COLUMN_NAME
    FROM INFORMATION_SCHEMA.COLUMNS
    WHERE TABLE_NAME = 'Guardia_Registros_Diagnosticos'
""")

for row in cursor_sqlserver.fetchall():
    print(row.COLUMN_NAME)


conn.close()
