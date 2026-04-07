import os
import sqlite3

import pandas as pd
import pyodbc

# ------------------------------
# CONFIGURACION
# ------------------------------

SQL_SERVER = os.getenv("SIPS_SQL_SERVER", "YOUR_SERVER")
SQL_DATABASE = os.getenv("SIPS_SQL_DATABASE", "SIntegralH")
SQL_USER = os.getenv("SIPS_SQL_USER", "YOUR_USER")
SQL_PASSWORD = os.getenv("SIPS_SQL_PASSWORD", "YOUR_PASSWORD")
SQL_DRIVER = os.getenv("SIPS_SQL_DRIVER", "ODBC Driver 17 for SQL Server")

SQL_CONN_STR = (
    f"DRIVER={{{SQL_DRIVER}}};"
    f"SERVER={SQL_SERVER};"
    f"DATABASE={SQL_DATABASE};"
    f"UID={SQL_USER};"
    f"PWD={SQL_PASSWORD};"
)

SQLITE_DB = "guardia.db"

# ------------------------------
# TABLAS A SINCRONIZAR
# ------------------------------

TABLAS = [
"sys_paciente",
"sys_profesional",
"guardia_registros",
"guardia_triage",
"guardia_registros_practicas",
"guardia_prescripciones",
"guardia_registros_diagnosticos_cie10",
"guardia_tipopracticas",
"guardia_tiposingreso",
"guardia_tiposegresos",
"guardia_registros_diagnosticos"
]

# ------------------------------
# CONEXIONES
# ------------------------------

print("Conectando a SQL Server...")
sql_conn = pyodbc.connect(SQL_CONN_STR)

print("Conectando a SQLite...")
sqlite_conn = sqlite3.connect(SQLITE_DB)

# ------------------------------
# FUNCION SINCRONIZACION
# ------------------------------

def sincronizar_tabla(tabla):

    print(f"\nSincronizando tabla: {tabla}")

    try:

        # obtener ultimo ID
        try:
            last_id_query = f"SELECT MAX(id) as id FROM {tabla}"
            last_id = pd.read_sql(last_id_query, sqlite_conn).iloc[0]["id"]

            if last_id is None:
                last_id = 0

        except:
            last_id = 0

        print(f"Último ID local: {last_id}")

        # consulta incremental
        query = f"""
        SELECT *
        FROM {tabla}
        WHERE id > {last_id}
        """

        df = pd.read_sql(query, sql_conn)

        if df.empty:
            print("No hay registros nuevos.")
            return

        print(f"Registros nuevos: {len(df)}")

        df.to_sql(
            tabla,
            sqlite_conn,
            if_exists="append",
            index=False
        )

        print("Insertados correctamente.")

    except Exception as e:
        print(f"Error sincronizando {tabla}: {e}")


# ------------------------------
# SINCRONIZAR TODAS LAS TABLAS
# ------------------------------

for tabla in TABLAS:
    sincronizar_tabla(tabla)

print("\nSincronización finalizada.")

sql_conn.close()
sqlite_conn.close()
