import os

import pandas as pd
import pyodbc

# ===============================
# CONFIGURACIÓN DE CONEXIÓN
# ===============================

SERVER = os.getenv("SIPS_SQL_SERVER", "YOUR_SERVER")
DATABASE = os.getenv("SIPS_SQL_DATABASE", "SIntegralH")
USER = os.getenv("SIPS_SQL_USER", "YOUR_USER")
PASSWORD = os.getenv("SIPS_SQL_PASSWORD", "YOUR_PASSWORD")
SQL_DRIVER = os.getenv("SIPS_SQL_DRIVER", "ODBC Driver 17 for SQL Server")

# ===============================
# CONEXIÓN
# ===============================

def conectar():
    conexion = pyodbc.connect(
        f"DRIVER={{{SQL_DRIVER}}};"
        f"SERVER={SERVER};"
        f"DATABASE={DATABASE};"
        f"UID={USER};"
        f"PWD={PASSWORD};"
    )
    return conexion


# ===============================
# OBTENER COLUMNAS DE UNA TABLA
# ===============================

def obtener_columnas(tabla):
    query = f"""
    SELECT 
        COLUMN_NAME,
        DATA_TYPE,
        CHARACTER_MAXIMUM_LENGTH
    FROM INFORMATION_SCHEMA.COLUMNS
    WHERE TABLE_NAME = '{tabla}'
    ORDER BY ORDINAL_POSITION
    """
    
    conn = conectar()
    df = pd.read_sql(query, conn)
    conn.close()
    return df


# ===============================
# OBTENER CLAVES FORÁNEAS
# ===============================

def obtener_relaciones(tabla):
    query = f"""
    SELECT
        fk.name AS FK_Name,
        tp.name AS Parent_Table,
        cp.name AS Parent_Column,
        tr.name AS Referenced_Table,
        cr.name AS Referenced_Column
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
    INNER JOIN sys.tables tp ON fk.parent_object_id = tp.object_id
    INNER JOIN sys.columns cp ON fkc.parent_column_id = cp.column_id AND cp.object_id = tp.object_id
    INNER JOIN sys.tables tr ON fk.referenced_object_id = tr.object_id
    INNER JOIN sys.columns cr ON fkc.referenced_column_id = cr.column_id AND cr.object_id = tr.object_id
    WHERE tp.name = '{tabla}'
    """
    
    conn = conectar()
    df = pd.read_sql(query, conn)
    conn.close()
    return df


# ===============================
# EJECUCIÓN PRINCIPAL
# ===============================

if __name__ == "__main__":

    tablas = [
        "Sys_Paciente",
        "Sys_Profesional",
        "Guardia_Registros_Clasificaciones"
    ]

    for tabla in tablas:
        print("\n" + "="*60)
        print(f"📋 TABLA: {tabla}")
        print("="*60)

        try:
            columnas = obtener_columnas(tabla)
            print("\n--- COLUMNAS ---")
            print(columnas)

            relaciones = obtener_relaciones(tabla)
            if not relaciones.empty:
                print("\n--- RELACIONES ---")
                print(relaciones)
            else:
                print("\n(No tiene claves foráneas definidas)")

            # Guardar en CSV
            columnas.to_csv(f"{tabla}_columnas.csv", index=False)
            relaciones.to_csv(f"{tabla}_relaciones.csv", index=False)

        except Exception as e:
            print(f"❌ Error con la tabla {tabla}: {e}")

    print("\n✅ Exploración finalizada")
