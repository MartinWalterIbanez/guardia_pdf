import sqlite3

DATABASE = "guardia.db"

def create_connection():
    return sqlite3.connect(DATABASE)

def create_tables():
    conn = create_connection()
    cursor = conn.cursor()

    # Tabla principal
    cursor.execute("""
    CREATE TABLE IF NOT EXISTS profesionales (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        sips_id INTEGER UNIQUE,
        apellido TEXT,
        nombre TEXT,
        matricula TEXT,
        numero_documento INTEGER,
        activo INTEGER
    )
    """)

    # Enfermería inicial (triage)
    cursor.execute("""
    CREATE TABLE IF NOT EXISTS pacientes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        sips_id INTEGER UNIQUE,
        historia_clinica INTEGER,
        apellido TEXT,
        nombre TEXT,
        numero_documento INTEGER,
        fecha_nacimiento TEXT,
        id_sexo INTEGER,
        activo INTEGER
    )
    """)
    # Enfermería inicial (triage)
    cursor.execute("""
    CREATE TABLE IF NOT EXISTS clasificaciones (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        sips_id INTEGER UNIQUE,
        nombre TEXT
    )
    """)

    conn.commit()
    conn.close()

if __name__ == "__main__":
    create_tables()
    print("Tablas creadas correctamente")
