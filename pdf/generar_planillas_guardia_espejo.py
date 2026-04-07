import argparse
import sqlite3
from io import BytesIO
from datetime import datetime
from pathlib import Path

from pypdf import PdfReader, PdfWriter
from reportlab.lib.utils import simpleSplit
from reportlab.pdfgen import canvas


BASE_DIR = Path(__file__).resolve().parents[1]
DB_PATH = BASE_DIR / "guardia_espejo.db"
TEMPLATE = BASE_DIR / "Planilla_guardia_form.pdf"
OUTPUT_DIR = BASE_DIR / "salidas"
FOOTER_RECTS = {
    "medico": [24, 34, 205, 46],
    "enfermeria": [300, 34, 480, 46],
}


def marcar_checkbox(valor):
    return "X" if valor else ""


def dict_rows(cursor):
    columns = [description[0] for description in cursor.description]
    return [dict(zip(columns, row)) for row in cursor.fetchall()]


def obtener_registros(cursor, fecha_desde=None, fecha_hasta=None, atencion_id=None, dni=None, atencion_ids=None):
    where = []
    params = []

    if atencion_id is not None:
        where.append("atencion_id = ?")
        params.append(atencion_id)

    if atencion_ids:
        placeholders = ",".join("?" for _ in atencion_ids)
        where.append(f"atencion_id IN ({placeholders})")
        params.extend(atencion_ids)

    if fecha_desde:
        where.append("date(fecha_ingreso_iso) >= ?")
        params.append(fecha_desde)

    if fecha_hasta:
        where.append("date(fecha_ingreso_iso) <= ?")
        params.append(fecha_hasta)

    if dni:
        where.append("replace(dni, '.', '') LIKE ?")
        params.append(f"%{dni.replace('.', '')}%")

    query = "SELECT * FROM planilla_guardia"
    if where:
        query += " WHERE " + " AND ".join(where)
    query += " ORDER BY fecha_ingreso_iso, atencion_id"

    cursor.execute(query, params)
    return dict_rows(cursor)


def campos_pdf(registro):
    return {
        "Apellido y Nombre": registro.get("apellido_nombre", ""),
        "Edad": registro.get("edad", ""),
        "DNI": registro.get("dni", ""),
        "Obra Social": registro.get("obra_social", ""),
        "Afiliando N°": registro.get("afiliado_numero", ""),
        "Fecha": registro.get("fecha", ""),
        "Hora de ingreso": registro.get("hora_ingreso", ""),
        "Hora de Egreso": registro.get("hora_egreso", ""),
        "H C": registro.get("historia_clinica", ""),
        "Ta": registro.get("ta", ""),
        "T": registro.get("temperatura", ""),
        "Pulso": registro.get("pulso", ""),
        "Saturación": registro.get("saturacion", ""),
        "Motivo de consulta": registro.get("motivo_consulta", ""),
        "INYECTABLE": registro.get("inyectable", ""),
        "PLAN DE ATENCION": registro.get("plan_atencion", ""),
        "Cual/es": registro.get("cuales_1", ""),
        "Cual/es_1": registro.get("cuales_2", ""),
        "Cual/es_2": registro.get("cuales_3", ""),
        "Resultados": registro.get("resultados_1", ""),
        "Cual/es_3": registro.get("prescripciones", ""),
        "Resultados_1": registro.get("resultados_2", ""),
        "DIAGNOSTICO AL EGRESO": registro.get("diagnostico_egreso", ""),
        "E_si": marcar_checkbox(registro.get("check_e")),
        "E_no": marcar_checkbox(not registro.get("check_e")),
        "SNG_si": marcar_checkbox(registro.get("check_sng")),
        "SNG_no": marcar_checkbox(not registro.get("check_sng")),
        "O_si": marcar_checkbox(registro.get("check_o")),
        "O_no": marcar_checkbox(not registro.get("check_o")),
        "Inm_si": marcar_checkbox(registro.get("check_inm")),
        "Inm_no": marcar_checkbox(not registro.get("check_inm")),
        "H_si": marcar_checkbox(registro.get("check_h")),
        "H_no": marcar_checkbox(not registro.get("check_h")),
        "Med_si": marcar_checkbox(registro.get("check_med")),
        "Med_no": marcar_checkbox(not registro.get("check_med")),
        "LAB_si": marcar_checkbox(registro.get("check_lab")),
        "LAB_no": marcar_checkbox(not registro.get("check_lab")),
        "IMG_si": marcar_checkbox(registro.get("check_img")),
        "IMG_no": marcar_checkbox(not registro.get("check_img")),
        "PQ_si": marcar_checkbox(registro.get("check_pq")),
        "PQ_no": marcar_checkbox(not registro.get("check_pq")),
        "Ob_si": marcar_checkbox(registro.get("check_ob")),
        "Ob_no": marcar_checkbox(not registro.get("check_ob")),
    }


def obtener_rectangulos_template():
    reader = PdfReader(str(TEMPLATE))
    page = reader.pages[0]
    result = {}

    for annot_ref in page.get("/Annots", []):
        annot = annot_ref.get_object()
        name = annot.get("/T")
        rect = annot.get("/Rect")
        if name and rect:
            result[str(name)] = [float(value) for value in rect]

    return result


def tamano_fuente(rect):
    height = rect[3] - rect[1]
    if height >= 24:
        return 9
    if height >= 16:
        return 8
    return 7


def dibujar_campo(pdf_canvas, name, value, rect):
    if value in (None, ""):
        return

    x1, y1, x2, y2 = rect
    width = max(x2 - x1 - 4, 10)
    height = y2 - y1
    font_size = tamano_fuente(rect)
    lines = simpleSplit(str(value), "Helvetica", font_size, width)
    max_lines = max(int(height // (font_size + 1)), 1)
    lines = lines[:max_lines]

    text = pdf_canvas.beginText()
    text.setFont("Helvetica", font_size)
    text.setLeading(font_size + 1)
    text.setTextOrigin(x1 + 2, y2 - font_size - 1)

    for line in lines:
        text.textLine(line)

    pdf_canvas.drawText(text)


def dibujar_footer(pdf_canvas, registro):
    for key in ("medico", "enfermeria"):
        value = registro.get(key, "")
        if not value:
            continue

        x1, y1, x2, y2 = FOOTER_RECTS[key]
        width = max(x2 - x1 - 4, 10)
        lines = simpleSplit(str(value), "Helvetica", 6, width)[:1]
        text = pdf_canvas.beginText()
        text.setFont("Helvetica", 6)
        text.setLeading(7)
        text.setTextOrigin(x1 + 2, y1 + 1)
        for line in lines:
            text.textLine(line)
        pdf_canvas.drawText(text)


def crear_overlay(registro, page_width, page_height, rectangulos):
    buffer = BytesIO()
    pdf_canvas = canvas.Canvas(buffer, pagesize=(page_width, page_height))

    for field_name, value in campos_pdf(registro).items():
        rect = rectangulos.get(field_name)
        if rect:
            dibujar_campo(pdf_canvas, field_name, value, rect)

    dibujar_footer(pdf_canvas, registro)
    pdf_canvas.save()
    buffer.seek(0)
    return PdfReader(buffer)


def generar_pdf_bytes(registros):
    rectangulos = obtener_rectangulos_template()
    writer_final = PdfWriter()

    for registro in registros:
        reader = PdfReader(str(TEMPLATE))
        page = reader.pages[0]
        overlay = crear_overlay(
            registro,
            float(page.mediabox.width),
            float(page.mediabox.height),
            rectangulos,
        )
        page.merge_page(overlay.pages[0])
        writer_final.add_page(page)

    buffer = BytesIO()
    writer_final.write(buffer)
    return buffer.getvalue()


def escribir_pdf(registros, salida_path):
    OUTPUT_DIR.mkdir(exist_ok=True)
    pdf_bytes = generar_pdf_bytes(registros)

    with open(salida_path, "wb") as output_file:
        output_file.write(pdf_bytes)


def parse_args():
    parser = argparse.ArgumentParser(
        description="Genera planillas PDF desde la tabla local planilla_guardia."
    )
    parser.add_argument("--db", default=str(DB_PATH), help="Ruta de la base SQLite espejo.")
    parser.add_argument("--desde", help="Fecha inicial YYYY-MM-DD.")
    parser.add_argument("--hasta", help="Fecha final YYYY-MM-DD.")
    parser.add_argument("--atencion-id", type=int, help="Genera solo una atencion.")
    parser.add_argument("--salida", help="Ruta del PDF de salida.")
    return parser.parse_args()


def main():
    args = parse_args()

    conn = sqlite3.connect(args.db)
    cursor = conn.cursor()

    try:
        registros = obtener_registros(
            cursor,
            fecha_desde=args.desde,
            fecha_hasta=args.hasta,
            atencion_id=args.atencion_id,
        )
    finally:
        conn.close()

    if not registros:
        raise SystemExit("No hay atenciones para los filtros indicados.")

    salida = args.salida
    if not salida:
        timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
        if args.atencion_id is not None:
            salida = OUTPUT_DIR / f"planilla_atencion_{args.atencion_id}_{timestamp}.pdf"
        else:
            salida = OUTPUT_DIR / f"planillas_guardia_{timestamp}.pdf"

    escribir_pdf(registros, salida)
    print(f"Planillas generadas: {len(registros)}")
    print(f"Archivo: {salida}")


if __name__ == "__main__":
    main()
