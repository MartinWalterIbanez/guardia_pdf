import sqlite3
from datetime import datetime
from pypdf import PdfReader, PdfWriter
import os

# ==============================
# CONFIGURACIÓN
# ==============================

DB_PATH = "guardia.db"
TEMPLATE = "Planilla_guardia_form.pdf"

os.makedirs("salidas", exist_ok=True)

OUTPUT_FILE = f"salidas/planillas_guardia_{datetime.now().strftime('%Y%m%d_%H%M%S')}.pdf"


# ==============================
# FUNCIONES
# ==============================

def marcar_checkbox(valor):
    return "/Yes" if valor else "/Off"


def obtener_practicas(cursor, id_guardia):
    cursor.execute("""
        SELECT idTipoPractica
        FROM guardia_practicas
        WHERE idRegistroGuardia = ?
    """, (id_guardia,))
    return [row[0] for row in cursor.fetchall()]


def generar_consolidado(fecha_desde, fecha_hasta):

    conn = sqlite3.connect(DB_PATH)
    cursor = conn.cursor()

    cursor.execute("""
        SELECT 
            g.id,
            g.fecha_ingreso,
            g.fecha_egreso,
            g.motivo_consulta,
            g.diagnostico_definitivo,
            p.apellido,
            p.nombre,
            p.dni
        FROM guardia_atencion g
        JOIN pacientes p ON g.paciente_id = p.id
        WHERE date(g.fecha_ingreso) BETWEEN ? AND ?
        ORDER BY g.fecha_ingreso
    """, (fecha_desde, fecha_hasta))

    registros = cursor.fetchall()

    writer_final = PdfWriter()

    print(f"📄 Generando {len(registros)} planillas...")

    for nro_planilla, data in enumerate(registros, start=1):

        (
            id_guardia,
            fecha_ingreso,
            fecha_egreso,
            motivo,
            diagnostico,
            apellido,
            nombre,
            dni
        ) = data

        practicas = obtener_practicas(cursor, id_guardia)

        # ⚠ AJUSTAR SEGÚN TU TABLA REAL
        SNG = 1 in practicas
        OXIGENO = 2 in practicas
        INMOV = 3 in practicas
        HIDRA = 4 in practicas
        MED = 5 in practicas
        LAB = 6 in practicas
        IMG = 7 in practicas
        PQ = 8 in practicas

        reader = PdfReader(TEMPLATE)
        writer_temp = PdfWriter()
        writer_temp.append(reader)

        fecha = ""
        hora_ingreso = ""
        hora_egreso = ""

        if fecha_ingreso:
            dt_ing = datetime.fromisoformat(fecha_ingreso)
            fecha = dt_ing.strftime("%d/%m/%Y")
            hora_ingreso = dt_ing.strftime("%H:%M")

        if fecha_egreso:
            dt_egr = datetime.fromisoformat(fecha_egreso)
            hora_egreso = dt_egr.strftime("%H:%M")

        campos = {

            # Numeración automática
            "Planilla N°": str(nro_planilla),

            # Texto
            "Apellido y Nombre": f"{apellido} {nombre}",
            "DNI": dni or "",
            "Fecha": fecha,
            "Hora de ingreso": hora_ingreso,
            "Hora de Egreso": hora_egreso,
            "Motivo de consulta": motivo or "",
            "DIAGNOSTICO AL EGRESO": diagnostico or "",

            # Checkboxes
            "SNG_si": marcar_checkbox(SNG),
            "SNG_no": marcar_checkbox(not SNG),

            "O_si": marcar_checkbox(OXIGENO),
            "O_no": marcar_checkbox(not OXIGENO),

            "Inm_si": marcar_checkbox(INMOV),
            "Inm_no": marcar_checkbox(not INMOV),

            "H_si": marcar_checkbox(HIDRA),
            "H_no": marcar_checkbox(not HIDRA),

            "Med_si": marcar_checkbox(MED),
            "Med_no": marcar_checkbox(not MED),

            "LAB_si": marcar_checkbox(LAB),
            "LAB_no": marcar_checkbox(not LAB),

            "IMG_si": marcar_checkbox(IMG),
            "IMG_no": marcar_checkbox(not IMG),

            "PQ_si": marcar_checkbox(PQ),
            "PQ_no": marcar_checkbox(not PQ),
        }

        writer_temp.update_page_form_field_values(
            writer_temp.pages[0],
            campos
        )

        # Aplanar formulario
        writer_temp.flatten()

        # Agregar al consolidado
        for page in writer_temp.pages:
            writer_final.add_page(page)

    conn.close()

    with open(OUTPUT_FILE, "wb") as f:
        writer_final.write(f)

    print("✅ Consolidado generado en:", OUTPUT_FILE)


# ==============================
# EJECUCIÓN
# ==============================

if __name__ == "__main__":
    generar_consolidado("2025-02-01", "2025-02-28")
