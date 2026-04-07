import os
import pyodbc
import sqlite3
from datetime import datetime

SERVER = os.getenv("SIPS_SQL_SERVER", "YOUR_SERVER")
DATABASE = os.getenv("SIPS_SQL_DATABASE", "SIntegralH")
USER = os.getenv("SIPS_SQL_USER", "YOUR_USER")
PASSWORD = os.getenv("SIPS_SQL_PASSWORD", "YOUR_PASSWORD")
SQL_DRIVER = os.getenv("SIPS_SQL_DRIVER", "ODBC Driver 17 for SQL Server")

BASE_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SQLITE_DB = os.path.join(BASE_DIR, "guardia.db")

def conectar_sqlserver():
    return pyodbc.connect(
        f"DRIVER={{{SQL_DRIVER}}};"
        f"SERVER={SERVER};"
        f"DATABASE={DATABASE};"
        f"UID={USER};"
        f"PWD={PASSWORD};"
    )

def conectar_sqlite():
    return sqlite3.connect(SQLITE_DB)

def ejecutar_etl(fecha):

    print(f"🔄 Ejecutando ETL para {fecha}")

    conn_sql = conectar_sqlserver()
    cursor_sql = conn_sql.cursor()

    query = """
    SELECT 
        r.id,
        r.historia,
        r.ingreso_fechaHora,
        r.egreso_fechaHora,
        r.medicoResponsable,
        r.motivoConsulta,
        r.diagnosticoDefinitivo,
        r.diagnosticoDefinitivo_CIE10,
        
        t.tensionArterial,
        t.frecuenciaCardiaca,
        t.frecuenciaRespiratoria,
        t.temperatura,
        t.saturacionOxigeno,
        t.observaciones,
        t.escalaDelDolor,
        t.triage

    FROM Guardia_Registros r
    LEFT JOIN Guardia_Triage t 
        ON r.id = t.registroGuardia

    WHERE CAST(r.ingreso_fechaHora AS DATE) = ?
    """

    cursor_sql.execute(query, (fecha,))
    rows = cursor_sql.fetchall()

    conn_sqlite = conectar_sqlite()
    cursor_sqlite = conn_sqlite.cursor()

    for row in rows:

        registro_id = row[0]

        # Evitar duplicados
        cursor_sqlite.execute(
            "SELECT id FROM guardia_atencion WHERE registro_id = ?",
            (registro_id,)
        )
        if cursor_sqlite.fetchone():
            continue

        ingreso_dt = row[2]
        egreso_dt = row[3]

        fecha_str = ingreso_dt.strftime("%Y-%m-%d") if ingreso_dt else None
        hora_ingreso = ingreso_dt.strftime("%H:%M:%S") if ingreso_dt else None
        hora_egreso = egreso_dt.strftime("%H:%M:%S") if egreso_dt else None

        # Insertar atención
        cursor_sqlite.execute("""
        INSERT INTO guardia_atencion 
        (registro_id, fecha, hora_ingreso, hora_egreso, hc, medico, tipo_atencion)
        VALUES (?, ?, ?, ?, ?, ?, ?)
        """, (
            registro_id,
            fecha_str,
            hora_ingreso,
            hora_egreso,
            row[1],   # historia
            row[4],   # medicoResponsable
            None
        ))

        atencion_id = cursor_sqlite.lastrowid

        # Insertar triage si existe
        if row[8] is not None:
            cursor_sqlite.execute("""
            INSERT INTO enfermeria_inicial
            (atencion_id, ta, pulso, temperatura, saturacion, motivo_consulta, clasificacion)
            VALUES (?, ?, ?, ?, ?, ?, ?)
            """, (
                atencion_id,
                row[8],   # tensionArterial
                row[9],   # frecuenciaCardiaca
                row[11],  # temperatura
                row[12],  # saturacionOxigeno
                row[5],   # motivoConsulta (desde registros)
                row[15]   # triage
            ))

    conn_sqlite.commit()
    conn_sqlite.close()
    conn_sql.close()

    print("✅ ETL finalizado correctamente")


if __name__ == "__main__":
    ejecutar_etl("2025-02-01")
