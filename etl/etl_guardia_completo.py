import os
import pyodbc
import sqlite3
from datetime import datetime

# ==============================
# CONFIGURACIÓN CONEXIÓN SIPS
# ==============================

SQL_DRIVER = os.getenv("SIPS_SQL_DRIVER", "ODBC Driver 17 for SQL Server")
SQL_SERVER = os.getenv("SIPS_SQL_SERVER", "YOUR_SERVER")
SQL_DATABASE = os.getenv("SIPS_SQL_DATABASE", "SIntegralH")
SQL_USER = os.getenv("SIPS_SQL_USER", "YOUR_USER")
SQL_PASSWORD = os.getenv("SIPS_SQL_PASSWORD", "YOUR_PASSWORD")

SQL_SERVER_CONN = (
    f"DRIVER={{{SQL_DRIVER}}};"
    f"SERVER={SQL_SERVER};"
    f"DATABASE={SQL_DATABASE};"
    f"UID={SQL_USER};"
    f"PWD={SQL_PASSWORD};"
)

# ==============================
# CONEXIONES
# ==============================

print("🔌 Conectando a SIPS...")
conn_sqlserver = pyodbc.connect(SQL_SERVER_CONN)
cursor_sqlserver = conn_sqlserver.cursor()

print("🗄 Creando guardia.db...")
conn_sqlite = sqlite3.connect("guardia.db")
cursor_sqlite = conn_sqlite.cursor()

# ==============================
# CREACIÓN MODELO BI
# ==============================

def crear_modelo():

    cursor_sqlite.executescript("""
    
    PRAGMA foreign_keys = ON;

    CREATE TABLE IF NOT EXISTS pacientes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        sips_id INTEGER UNIQUE,
        dni TEXT,
        apellido TEXT,
        nombre TEXT
    );

    CREATE TABLE IF NOT EXISTS profesionales (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        sips_id INTEGER UNIQUE,
        apellido TEXT,
        nombre TEXT
    );

    CREATE TABLE IF NOT EXISTS clasificaciones (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        sips_id INTEGER UNIQUE,
        nombre TEXT
    );

    CREATE TABLE IF NOT EXISTS guardia_atencion (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        sips_id INTEGER UNIQUE,
        paciente_id INTEGER,
        profesional_id INTEGER,
        clasificacion_id INTEGER,
        fecha_ingreso TEXT,
        fecha_egreso TEXT,
        motivo_consulta TEXT,
        evolucion_medica TEXT,
        evolucion_enfermeria TEXT,
        datos_enfermeria TEXT,
        diagnostico_definitivo TEXT,
        cie10 TEXT,
        FOREIGN KEY (paciente_id) REFERENCES pacientes(id),
        FOREIGN KEY (profesional_id) REFERENCES profesionales(id),
        FOREIGN KEY (clasificacion_id) REFERENCES clasificaciones(id)
    );

    CREATE TABLE IF NOT EXISTS guardia_diagnosticos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        sips_id INTEGER UNIQUE,
        registro_id INTEGER,
        tipo_anotacion INTEGER,
        observacion TEXT,
        fecha TEXT,
        FOREIGN KEY (registro_id) REFERENCES guardia_atencion(id)
    );

    CREATE TABLE IF NOT EXISTS guardia_practicas (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        sips_id INTEGER UNIQUE,
        registro_id INTEGER,
        tipo_anotacion INTEGER,
        observacion TEXT,
        fecha TEXT,
        FOREIGN KEY (registro_id) REFERENCES guardia_atencion(id)
    );

    CREATE INDEX IF NOT EXISTS idx_guardia_fecha 
        ON guardia_atencion(fecha_ingreso);

    CREATE INDEX IF NOT EXISTS idx_guardia_paciente 
        ON guardia_atencion(paciente_id);

    CREATE INDEX IF NOT EXISTS idx_guardia_prof 
        ON guardia_atencion(profesional_id);

    CREATE INDEX IF NOT EXISTS idx_diag_registro 
        ON guardia_diagnosticos(registro_id);

    CREATE INDEX IF NOT EXISTS idx_pract_registro 
        ON guardia_practicas(registro_id);

    """)

    conn_sqlite.commit()
    print("✅ Modelo BI creado")


# ==============================
# DIMENSIONES
# ==============================

def extraer_pacientes():
    print("📥 Pacientes...")

    cursor_sqlserver.execute("""
        SELECT 
            idPaciente,
            numeroDocumento,
            apellido,
            nombre
        FROM Sys_Paciente
        WHERE activo = 1
    """)

    for row in cursor_sqlserver.fetchall():
        cursor_sqlite.execute("""
            INSERT OR IGNORE INTO pacientes
            (sips_id, dni, apellido, nombre)
            VALUES (?, ?, ?, ?)
        """, (
            row.idPaciente,
            row.numeroDocumento,
            row.apellido,
            row.nombre
        ))

    conn_sqlite.commit()



def extraer_profesionales():
    print("📥 Profesionales...")

    cursor_sqlserver.execute("""
        SELECT idProfesional, apellido, nombre
        FROM Sys_Profesional
    """)

    for row in cursor_sqlserver.fetchall():
        cursor_sqlite.execute("""
            INSERT OR IGNORE INTO profesionales
            (sips_id, apellido, nombre)
            VALUES (?, ?, ?)
        """, (row.idProfesional, row.apellido, row.nombre))

    conn_sqlite.commit()


def extraer_clasificaciones():
    print("📥 Clasificaciones...")

    cursor_sqlserver.execute("""
        SELECT id, nombre
        FROM Guardia_Registros_Clasificaciones
    """)

    for row in cursor_sqlserver.fetchall():
        cursor_sqlite.execute("""
            INSERT OR IGNORE INTO clasificaciones
            (sips_id, nombre)
            VALUES (?, ?)
        """, (row.id, row.nombre))

    conn_sqlite.commit()


# ==============================
# HECHOS PRINCIPALES
# ==============================

def obtener_id_interno(tabla, sips_id):
    cursor_sqlite.execute(
        f"SELECT id FROM {tabla} WHERE sips_id = ?",
        (sips_id,)
    )
    result = cursor_sqlite.fetchone()
    return result[0] if result else None


def extraer_guardia():

    print("📥 Guardia...")

    cursor_sqlserver.execute("""
        SELECT 
            id,
            historia,
            medicoResponsable,
            clasificacion,
            ingreso_fechaHora,
            egreso_fechaHora,
            motivoConsulta,
            evolucionMedica,
            evolucionEnfermeria,
            datosEnfermeria,
            diagnosticoDefinitivo,
            diagnosticoDefinitivo_CIE10
        FROM Guardia_Registros
    """)

    for row in cursor_sqlserver.fetchall():

        paciente_id = obtener_id_interno("pacientes", row.historia)
        profesional_id = obtener_id_interno("profesionales", row.medicoResponsable)
        clasificacion_id = obtener_id_interno("clasificaciones", row.clasificacion)

        cursor_sqlite.execute("""
            INSERT OR IGNORE INTO guardia_atencion
            (sips_id, paciente_id, profesional_id, clasificacion_id,
             fecha_ingreso, fecha_egreso, motivo_consulta,
             evolucion_medica, evolucion_enfermeria,
             datos_enfermeria, diagnostico_definitivo, cie10)
            VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        """, (
            row.id,
            paciente_id,
            profesional_id,
            clasificacion_id,
            str(row.ingreso_fechaHora) if row.ingreso_fechaHora else None,
            str(row.egreso_fechaHora) if row.egreso_fechaHora else None,
            row.motivoConsulta,
            row.evolucionMedica,
            row.evolucionEnfermeria,
            row.datosEnfermeria,
            row.diagnosticoDefinitivo,
            row.diagnosticoDefinitivo_CIE10
        ))

    conn_sqlite.commit()



# ==============================
# DIAGNÓSTICOS
# ==============================

def extraer_diagnosticos():

    print("📥 Diagnósticos...")

    cursor_sqlserver.execute("""
        SELECT 
            id,
            idRegistroGuardia,
            tipoAnotacion,
            Observacion,
            fecha
        FROM Guardia_Registros_Diagnosticos
    """)

    for row in cursor_sqlserver.fetchall():

        registro_id = obtener_id_interno(
            "guardia_atencion",
            row.idRegistroGuardia
        )

        cursor_sqlite.execute("""
            INSERT OR IGNORE INTO guardia_diagnosticos
            (sips_id, registro_id, tipo_anotacion, observacion, fecha)
            VALUES (?, ?, ?, ?, ?)
        """, (
            row.id,
            registro_id,
            row.tipoAnotacion,
            row.Observacion,
            str(row.fecha) if row.fecha else None
        ))

    conn_sqlite.commit()



# ==============================
# PRÁCTICAS
# ==============================

def extraer_practicas():

    print("📥 Prácticas...")

    cursor_sqlserver.execute("""
        SELECT 
            id,
            idRegistroGuardia,
            fecha,
            idTipoPractica,
            idPrioridad,
            idEstado,
            observaciones,
            url
        FROM Guardia_Registros_Practicas
    """)

    for row in cursor_sqlserver.fetchall():

        registro_id = obtener_id_interno(
            "guardia_atencion",
            row.idRegistroGuardia
        )

        cursor_sqlite.execute("""
            INSERT OR IGNORE INTO guardia_practicas
            (sips_id, registro_id, tipo_anotacion, observacion, fecha)
            VALUES (?, ?, ?, ?, ?)
        """, (
            row.id,
            registro_id,
            row.idTipoPractica,  # usamos como tipo
            row.observaciones,
            str(row.fecha) if row.fecha else None
        ))

    conn_sqlite.commit()



# ==============================
# EJECUCIÓN
# ==============================

if __name__ == "__main__":

    crear_modelo()

    extraer_pacientes()
    extraer_profesionales()
    extraer_clasificaciones()

    extraer_guardia()
    extraer_diagnosticos()
    extraer_practicas()

    print("🎯 ETL BI COMPLETO FINALIZADO")

    conn_sqlite.close()
    conn_sqlserver.close()
