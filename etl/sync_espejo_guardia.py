import os
import sqlite3
from pathlib import Path

import pandas as pd
import pyodbc


BASE_DIR = Path(__file__).resolve().parents[1]
SQLITE_DB = BASE_DIR / "guardia_espejo.db"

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
    "TrustServerCertificate=yes;"
    "ApplicationIntent=ReadOnly;"
)

TABLE_QUERIES = {
    "mirror_sys_paciente": """
        SELECT
            idPaciente,
            historiaClinica,
            apellido,
            nombre,
            numeroDocumento,
            fechaNacimiento,
            idObraSocial,
            numeroAfiliado,
            activo
        FROM dbo.Sys_Paciente
    """,
    "mirror_sys_profesional": """
        SELECT
            idProfesional,
            apellido,
            nombre,
            matricula,
            numeroDocumento,
            idUsuario,
            activo
        FROM dbo.Sys_Profesional
    """,
    "mirror_sys_usuario": """
        SELECT
            idUsuario,
            apellido,
            nombre,
            username,
            firmaValidacion,
            documento,
            activo
        FROM dbo.Sys_Usuario
    """,
    "mirror_sys_obrasocial": """
        SELECT
            idObraSocial,
            nombre
        FROM dbo.Sys_ObraSocial
    """,
    "mirror_guardia_clasificaciones": """
        SELECT
            id,
            nombre
        FROM dbo.Guardia_Registros_Clasificaciones
    """,
    "mirror_guardia_tipo_practicas": """
        SELECT
            id,
            idPadre,
            clase,
            nombre,
            urlIcono,
            vinculadoPrestaciones,
            advertencia
        FROM dbo.Guardia_TipoPracticas
    """,
    "mirror_guardia_registros_diagnosticos_cie10": """
        SELECT
            id,
            idRegistroGuardia,
            tipoDiagnostico,
            idCie10,
            fecha,
            primeraVez,
            diagnosticoManual
        FROM dbo.Guardia_Registros_Diagnosticos_Cie10
    """,
    "mirror_sys_cie10": """
        SELECT
            ID,
            CODIGO,
            Nombre
        FROM dbo.Sys_CIE10
    """,
    "mirror_guardia_registros": """
        SELECT
            id,
            historia,
            ingreso_fechaHora,
            atencion_fechaHora,
            egreso_fechaHora,
            clasificacion,
            medicoResponsable,
            motivoConsulta,
            datosEnfermeria,
            evolucionEnfermeria,
            evolucionMedica,
            diagnosticoDefinitivo,
            observaciones,
            estado_actual,
            egreso_tipo
        FROM dbo.Guardia_Registros
    """,
    "mirror_guardia_triage": """
        SELECT
            id,
            registroGuardia,
            fechaHora,
            tensionArterial,
            frecuenciaCardiaca,
            frecuenciaRespiratoria,
            temperatura,
            saturacionOxigeno,
            audit_user,
            observaciones,
            escalaDelDolor,
            idClasificacion,
            triage
        FROM dbo.Guardia_Triage
    """,
    "mirror_guardia_prescripciones": """
        SELECT
            id,
            id_Registro,
            isPrescMedica,
            prescripcion,
            observacion,
            isTerminada,
            fecha,
            fechaRealizada
        FROM dbo.Guardia_Prescripciones
    """,
    "mirror_guardia_registros_practicas": """
        SELECT
            id,
            idRegistroGuardia,
            fecha,
            idTipoPractica,
            idPrioridad,
            idEstado,
            observaciones,
            url
        FROM dbo.Guardia_Registros_Practicas
    """,
}

INDEXES = {
    "mirror_sys_paciente": [
        "CREATE INDEX IF NOT EXISTS idx_mirror_sys_paciente_historia ON mirror_sys_paciente(historiaClinica)",
        "CREATE INDEX IF NOT EXISTS idx_mirror_sys_paciente_obra ON mirror_sys_paciente(idObraSocial)",
    ],
    "mirror_guardia_registros": [
        "CREATE INDEX IF NOT EXISTS idx_mirror_guardia_registros_historia ON mirror_guardia_registros(historia)",
        "CREATE INDEX IF NOT EXISTS idx_mirror_guardia_registros_ingreso ON mirror_guardia_registros(ingreso_fechaHora)",
    ],
    "mirror_guardia_triage": [
        "CREATE INDEX IF NOT EXISTS idx_mirror_guardia_triage_registro ON mirror_guardia_triage(registroGuardia)",
    ],
    "mirror_sys_usuario": [
        "CREATE INDEX IF NOT EXISTS idx_mirror_sys_usuario_id ON mirror_sys_usuario(idUsuario)",
    ],
    "mirror_guardia_prescripciones": [
        "CREATE INDEX IF NOT EXISTS idx_mirror_guardia_prescripciones_registro ON mirror_guardia_prescripciones(id_Registro)",
    ],
    "mirror_guardia_registros_practicas": [
        "CREATE INDEX IF NOT EXISTS idx_mirror_guardia_practicas_registro ON mirror_guardia_registros_practicas(idRegistroGuardia)",
        "CREATE INDEX IF NOT EXISTS idx_mirror_guardia_practicas_tipo ON mirror_guardia_registros_practicas(idTipoPractica)",
    ],
    "mirror_guardia_registros_diagnosticos_cie10": [
        "CREATE INDEX IF NOT EXISTS idx_mirror_guardia_diag_cie10_registro ON mirror_guardia_registros_diagnosticos_cie10(idRegistroGuardia)",
        "CREATE INDEX IF NOT EXISTS idx_mirror_guardia_diag_cie10_id ON mirror_guardia_registros_diagnosticos_cie10(idCie10)",
    ],
    "mirror_sys_cie10": [
        "CREATE INDEX IF NOT EXISTS idx_mirror_sys_cie10_id ON mirror_sys_cie10(ID)",
    ],
}


def connect_sql_server():
    return pyodbc.connect(SQL_CONN_STR)


def connect_sqlite():
    return sqlite3.connect(SQLITE_DB)


def sync_table(table_name, query, sql_conn, sqlite_conn):
    print(f"Sincronizando {table_name}...")
    dataframe = pd.read_sql(query, sql_conn)
    dataframe.to_sql(table_name, sqlite_conn, if_exists="replace", index=False)

    cursor = sqlite_conn.cursor()
    for statement in INDEXES.get(table_name, []):
        cursor.execute(statement)
    sqlite_conn.commit()

    print(f"  {len(dataframe)} filas copiadas al espejo local.")


def main():
    print("Conectando a SQL Server en modo solo lectura...")
    sql_conn = connect_sql_server()

    print(f"Conectando a SQLite local: {SQLITE_DB}")
    sqlite_conn = connect_sqlite()

    try:
        for table_name, query in TABLE_QUERIES.items():
            sync_table(table_name, query, sql_conn, sqlite_conn)
    finally:
        sqlite_conn.close()
        sql_conn.close()

    print("Sincronizacion espejo finalizada.")


if __name__ == "__main__":
    main()
