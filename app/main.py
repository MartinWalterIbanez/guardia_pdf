import sqlite3
import sys
from pathlib import Path

from fastapi import FastAPI, HTTPException, Query
from fastapi.responses import FileResponse, HTMLResponse, JSONResponse, StreamingResponse

BASE_DIR = Path(__file__).resolve().parent
PROJECT_DIR = BASE_DIR.parent
if str(PROJECT_DIR) not in sys.path:
    sys.path.insert(0, str(PROJECT_DIR))

from pdf.generar_planillas_guardia_espejo import generar_pdf_bytes, obtener_registros

DB_PATH = PROJECT_DIR / "guardia_espejo.db"
INDEX_HTML = BASE_DIR / "index.html"

app = FastAPI(title="Planillas de Guardia")


def get_connection():
    connection = sqlite3.connect(DB_PATH)
    connection.row_factory = sqlite3.Row
    return connection


def ensure_database():
    if not DB_PATH.exists():
        raise HTTPException(
            status_code=404,
            detail=f"No existe la base espejo: {DB_PATH}",
        )


def dict_rows(cursor):
    return [dict(row) for row in cursor.fetchall()]


def query_planillas(desde=None, hasta=None, dni=None, atencion_ids=None, limit=500):
    ensure_database()
    conn = get_connection()
    cursor = conn.cursor()

    where = []
    params = []

    if desde:
      where.append("date(fecha_ingreso_iso) >= ?")
      params.append(desde)

    if hasta:
      where.append("date(fecha_ingreso_iso) <= ?")
      params.append(hasta)

    if dni:
      where.append("replace(dni, '.', '') LIKE ?")
      params.append(f"%{dni.replace('.', '')}%")

    if atencion_ids:
      placeholders = ",".join("?" for _ in atencion_ids)
      where.append(f"atencion_id IN ({placeholders})")
      params.extend(atencion_ids)

    query = """
        SELECT
            atencion_id,
            fecha_ingreso_iso,
            fecha,
            hora_ingreso,
            apellido_nombre,
            dni,
            historia_clinica,
            motivo_consulta,
            diagnostico_egreso
        FROM planilla_guardia
    """

    if where:
      query += " WHERE " + " AND ".join(where)

    query += " ORDER BY fecha_ingreso_iso DESC, atencion_id DESC LIMIT ?"
    params.append(limit)

    try:
      cursor.execute(query, params)
      return dict_rows(cursor)
    except sqlite3.OperationalError as exc:
      raise HTTPException(
          status_code=500,
          detail="La tabla planilla_guardia no esta disponible. Ejecuta antes el ETL espejo y la construccion de planillas.",
      ) from exc
    finally:
      conn.close()


@app.get("/", response_class=HTMLResponse)
def home():
    return FileResponse(INDEX_HTML)


@app.get("/api/buscar", response_class=JSONResponse)
def buscar_planillas(
    desde: str | None = None,
    hasta: str | None = None,
    dni: str | None = None,
    limit: int = Query(default=500, ge=1, le=2000),
):
    items = query_planillas(desde=desde, hasta=hasta, dni=dni, limit=limit)
    return {"total": len(items), "items": items}


def build_pdf_response(atencion_ids):
    ensure_database()
    conn = get_connection()
    cursor = conn.cursor()

    try:
        registros = obtener_registros(cursor, atencion_ids=atencion_ids)
    except sqlite3.OperationalError as exc:
        raise HTTPException(
            status_code=500,
            detail="La tabla planilla_guardia no esta disponible. Ejecuta antes el ETL espejo y la construccion de planillas.",
        ) from exc
    finally:
        conn.close()

    if not registros:
        raise HTTPException(status_code=404, detail="No se encontraron atenciones para imprimir.")

    pdf_bytes = generar_pdf_bytes(registros)
    return StreamingResponse(
        iter([pdf_bytes]),
        media_type="application/pdf",
        headers={"Content-Disposition": 'inline; filename="planillas_guardia.pdf"'},
    )


@app.get("/api/planillas/preview")
def preview_planilla(atencion_id: int):
    return build_pdf_response([atencion_id])


@app.get("/api/planillas/imprimir")
def imprimir_planillas(atencion_id: list[int] = Query(default=[])):
    if not atencion_id:
        raise HTTPException(status_code=400, detail="Debe indicar al menos una atencion.")
    return build_pdf_response(atencion_id)
