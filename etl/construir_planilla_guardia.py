import argparse
import re
import sqlite3
from collections import defaultdict
from datetime import datetime, timedelta, timezone
from pathlib import Path
from zoneinfo import ZoneInfo


BASE_DIR = Path(__file__).resolve().parents[1]
SQLITE_DB = BASE_DIR / "guardia_espejo.db"
LOCAL_TZ = ZoneInfo("America/Argentina/Buenos_Aires")

SOURCE_TABLES = {
    "registros": ["mirror_guardia_registros", "Guardia_Registros"],
    "triage": ["mirror_guardia_triage", "Guardia_Triage"],
    "pacientes": ["mirror_sys_paciente", "Sys_Paciente"],
    "profesionales": ["mirror_sys_profesional", "Sys_Profesional"],
    "usuarios": ["mirror_sys_usuario", "Sys_Usuario"],
    "obras_sociales": ["mirror_sys_obrasocial", "Sys_ObraSocial"],
    "practicas": ["mirror_guardia_registros_practicas", "Guardia_Registros_Practicas"],
    "tipo_practicas": ["mirror_guardia_tipo_practicas", "guardia_tipopracticas", "Guardia_TipoPracticas"],
    "prescripciones": ["mirror_guardia_prescripciones", "Guardia_Prescripciones"],
    "clasificaciones": ["mirror_guardia_clasificaciones", "Guardia_Registros_Clasificaciones"],
    "diag_cie10": ["mirror_guardia_registros_diagnosticos_cie10", "Guardia_Registros_Diagnosticos_Cie10"],
    "sys_cie10": ["mirror_sys_cie10", "Sys_CIE10"],
}

CHECKBOX_RULES = {
    "e": ("electrocardiograma", "electro", "ecg"),
    "sng": ("sonda nasogastrica", "sonda nasog", "sng"),
    "o": ("oxigen", "o2", "nebul"),
    "inm": ("inmov", "yeso", "ferula"),
    "h": ("venoclisis", "hidrat", "suero", "solucion", "solución"),
    "med": ("medic", "farmac", "amp", "ev", "im", "vo"),
    "lab": ("laboratorio", "hemograma", "uro", "sub unidad beta", "bioquim"),
    "img": ("tomograf", "radiolog", "ecograf", "doppler", "rx", "reson", "imagen", "endoscop"),
    "pq": ("quir", "sutura", "taponaje", "aspir", "puncion", "curacion", "curación", "rcp"),
    "ob": ("observacion", "observación"),
}


def normalize_text(value):
    if value is None:
        return ""
    text = str(value).strip()
    return re.sub(r"\s+", " ", text)


def is_likely_staff_signature(text):
    candidate = normalize_text(text)
    if not candidate:
        return False

    letters_only = re.sub(r"[^A-Za-zÁÉÍÓÚÑÜáéíóúñü ]", "", candidate).strip()
    words = [word for word in letters_only.split() if word]
    if not words:
        return False

    all_upper = all(word == word.upper() for word in words)
    return all_upper and len(words) <= 3 and len(letters_only) <= 30


def clean_clinical_text(value):
    text = normalize_text(value)
    if not text:
        return ""

    chunks = [normalize_text(chunk) for chunk in text.split("|")]
    filtered = []

    for chunk in chunks:
        lowered = chunk.lower()
        if not chunk:
            continue
        if is_likely_staff_signature(chunk):
            continue
        if "firma y sello" in lowered:
            continue
        filtered.append(chunk)

    return " | ".join(filtered)


def parse_datetime(value):
    if value in (None, "", 0):
        return None

    if isinstance(value, datetime):
        return value

    if isinstance(value, (int, float)):
        as_number = float(value)
        seconds = as_number / 1000 if abs(as_number) > 10_000_000_000 else as_number
        epoch = datetime(1970, 1, 1, tzinfo=timezone.utc)
        return (epoch + timedelta(seconds=seconds)).astimezone(LOCAL_TZ).replace(tzinfo=None)

    text = str(value).strip()
    if not text:
        return None

    if text.isdigit():
        return parse_datetime(int(text))

    for candidate in (
        text,
        text.replace("T", " "),
        text.split(".")[0],
        text.replace("T", " ").split(".")[0],
    ):
        try:
            return datetime.fromisoformat(candidate)
        except ValueError:
            continue

    return None


def format_date(value):
    dt_value = parse_datetime(value)
    return dt_value.strftime("%d/%m/%Y") if dt_value else ""


def format_time(value):
    dt_value = parse_datetime(value)
    return dt_value.strftime("%H:%M") if dt_value else ""


def format_temperature(value):
    if value in (None, ""):
        return ""
    try:
        return f"{float(value):.1f}"
    except (TypeError, ValueError):
        return normalize_text(value)


def compute_age(birth_value, reference_value):
    birth_dt = parse_datetime(birth_value)
    reference_dt = parse_datetime(reference_value)
    if not birth_dt or not reference_dt:
        return ""

    years = reference_dt.year - birth_dt.year
    before_birthday = (reference_dt.month, reference_dt.day) < (birth_dt.month, birth_dt.day)
    if before_birthday:
        years -= 1
    return str(max(years, 0))


def split_lines(texts, limit):
    values = [clean_clinical_text(text) for text in texts if clean_clinical_text(text)]
    joined = " | ".join(values)
    return joined[:limit]


def unique_preserve_order(values):
    seen = set()
    result = []
    for value in values:
        cleaned = clean_clinical_text(value)
        if not cleaned:
            continue
        key = cleaned.lower()
        if key in seen:
            continue
        seen.add(key)
        result.append(cleaned)
    return result


def list_tables(cursor):
    return {
        row[0]
        for row in cursor.execute(
            "SELECT name FROM sqlite_master WHERE type IN ('table', 'view')"
        ).fetchall()
    }


def resolve_table(cursor, key, required=True):
    available = list_tables(cursor)
    for candidate in SOURCE_TABLES[key]:
        if candidate in available:
            return candidate
    if required:
        raise RuntimeError(f"No encontre una tabla local compatible para '{key}'.")
    return None


def fetch_rows(cursor):
    columns = [description[0] for description in cursor.description]
    return [dict(zip(columns, row)) for row in cursor.fetchall()]


def load_lookup(cursor, table_name, key_column):
    if not table_name:
        return {}
    cursor.execute(f"SELECT * FROM {table_name}")
    rows = fetch_rows(cursor)
    return {row[key_column]: row for row in rows}


def display_name(apellido, nombre):
    return " ".join(
        part for part in (normalize_text(apellido), normalize_text(nombre)) if part
    )


def display_user_name(row):
    if not row:
        return ""

    signature = clean_clinical_text(row.get("firmaValidacion"))
    if signature:
        return signature

    full_name = display_name(row.get("apellido"), row.get("nombre"))
    if full_name:
        return full_name

    return normalize_text(row.get("username"))


def load_patients(cursor, table_name):
    if not table_name:
        return {}

    cursor.execute(f"SELECT * FROM {table_name}")
    rows = fetch_rows(cursor)
    result = {}

    for row in rows:
        id_paciente = row.get("idPaciente")
        historia_clinica = row.get("historiaClinica")

        if id_paciente not in (None, ""):
            result[id_paciente] = row

        if historia_clinica not in (None, "", 0):
            result[historia_clinica] = row

    return result


def load_professionals(cursor, table_name):
    if not table_name:
        return {}

    cursor.execute(f"SELECT * FROM {table_name}")
    rows = fetch_rows(cursor)
    result = {}

    for row in rows:
        prof_id = row.get("idProfesional")
        user_id = row.get("idUsuario")

        if prof_id not in (None, ""):
            result[("prof_id", prof_id)] = row

        if user_id not in (None, "", 0):
            result[("user_id", user_id)] = row

    return result


def build_last_name_indexes(users):
    index = {}
    for row in users.values():
        apellido = normalize_text(row.get("apellido")).upper()
        if apellido:
            index[apellido] = row
    return index


def resolve_nurse_name(triage_row, registro, usuarios, profesionales, user_last_name_index):
    audit_user = triage_row.get("audit_user")

    nurse_user = None
    if audit_user not in (None, ""):
        nurse_user = usuarios.get(audit_user)
        if nurse_user is None:
            try:
                nurse_user = usuarios.get(int(audit_user))
            except (TypeError, ValueError):
                nurse_user = None
    if nurse_user:
        return display_user_name(nurse_user)

    nurse_professional = None
    if audit_user not in (None, ""):
        nurse_professional = profesionales.get(("user_id", audit_user))
        if nurse_professional is None:
            try:
                nurse_professional = profesionales.get(("user_id", int(audit_user)))
            except (TypeError, ValueError):
                nurse_professional = None
    if nurse_professional:
        return display_name(nurse_professional.get("apellido"), nurse_professional.get("nombre"))

    raw_hint = normalize_text(registro.get("datosEnfermeria")).upper()
    if raw_hint:
        best_match = None
        best_length = -1
        for apellido, row in user_last_name_index.items():
            if apellido and apellido in raw_hint and len(apellido) > best_length:
                best_match = row
                best_length = len(apellido)
        if best_match:
            return display_user_name(best_match)

    return ""


def load_practices(cursor, table_practicas, table_tipos):
    if not table_practicas or not table_tipos:
        return defaultdict(list)
    query = f"""
        SELECT
            gp.idRegistroGuardia,
            gp.idTipoPractica,
            gp.observaciones,
            tp.nombre AS tipo_nombre,
            tp.clase AS tipo_clase
        FROM {table_practicas} gp
        LEFT JOIN {table_tipos} tp ON tp.id = gp.idTipoPractica
    """
    cursor.execute(query)
    result = defaultdict(list)
    for row in fetch_rows(cursor):
        result[row["idRegistroGuardia"]].append(row)
    return result


def load_prescriptions(cursor, table_prescripciones):
    if not table_prescripciones:
        return defaultdict(list)
    query = f"""
        SELECT
            id_Registro,
            isPrescMedica,
            prescripcion,
            observacion,
            isTerminada
        FROM {table_prescripciones}
    """
    cursor.execute(query)
    result = defaultdict(list)
    for row in fetch_rows(cursor):
        result[row["id_Registro"]].append(row)
    return result


def load_latest_triage(cursor, table_triage):
    if not table_triage:
        return {}
    query = f"""
        SELECT *
        FROM {table_triage}
        ORDER BY registroGuardia, fechaHora, id
    """
    cursor.execute(query)
    latest = {}
    for row in fetch_rows(cursor):
        latest[row["registroGuardia"]] = row
    return latest


def load_cie10_rows(cursor, table_diag_cie10, table_sys_cie10):
    if not table_diag_cie10:
        return defaultdict(list)

    if table_sys_cie10:
        query = f"""
            SELECT
                d.idRegistroGuardia,
                d.idCie10,
                d.diagnosticoManual,
                s.CODIGO AS codigo,
                s.Nombre AS nombre
            FROM {table_diag_cie10} d
            LEFT JOIN {table_sys_cie10} s ON s.ID = d.idCie10
            ORDER BY d.idRegistroGuardia, d.id
        """
    else:
        query = f"""
            SELECT
                idRegistroGuardia,
                idCie10,
                diagnosticoManual,
                NULL AS codigo,
                NULL AS nombre
            FROM {table_diag_cie10}
            ORDER BY idRegistroGuardia, id
        """

    cursor.execute(query)
    result = defaultdict(list)
    for row in fetch_rows(cursor):
        result[row["idRegistroGuardia"]].append(row)
    return result


def any_match(texts, keywords):
    normalized = " ".join(normalize_text(text).lower() for text in texts if text)
    return any(keyword in normalized for keyword in keywords)


def derive_checkbox_values(practices, prescriptions):
    practice_names = [row.get("tipo_nombre") for row in practices]
    practice_notes = [row.get("observaciones") for row in practices]
    prescription_texts = [row.get("prescripcion") for row in prescriptions]
    all_texts = practice_names + practice_notes + prescription_texts

    values = {key: int(any_match(all_texts, keywords)) for key, keywords in CHECKBOX_RULES.items()}

    if prescriptions:
        values["med"] = 1

    return values


def classify_detail_bucket(tipo_nombre, observacion):
    texts = [tipo_nombre, observacion]
    if any_match(texts, CHECKBOX_RULES["lab"]):
        return "lab"
    if any_match(texts, CHECKBOX_RULES["img"]):
        return "img"
    if any_match(texts, CHECKBOX_RULES["pq"]):
        return "pq"
    if any_match(texts, CHECKBOX_RULES["med"]) or any_match(texts, CHECKBOX_RULES["h"]):
        return "med"
    return None


def build_diagnosis_text(registro, cie10_rows):
    base_diagnosis = clean_clinical_text(registro.get("diagnosticoDefinitivo"))
    cie10_parts = []

    for row in cie10_rows:
        code = normalize_text(row.get("codigo"))
        name = clean_clinical_text(row.get("nombre"))
        manual = clean_clinical_text(row.get("diagnosticoManual"))
        cie_id = normalize_text(row.get("idCie10"))

        if code and name:
            cie10_parts.append(f"{code} {name}")
        elif name:
            cie10_parts.append(name)
        elif manual:
            cie10_parts.append(manual)
        elif cie_id:
            cie10_parts.append(f"CIE10 {cie_id}")

    pieces = []
    if base_diagnosis:
        pieces.append(base_diagnosis)
    for part in cie10_parts:
        if part and part not in pieces:
            pieces.append(part)

    return " | ".join(pieces)[:250]


def build_plan_text(practices, prescriptions, base_row):
    procedimientos = []
    interconsultas = []
    estudios = []
    observaciones = []
    detalle_medicacion = []
    detalle_laboratorio = []
    detalle_imagenes = []
    detalle_pq = []

    for practice in practices:
        tipo_nombre = normalize_text(practice.get("tipo_nombre"))
        observacion = clean_clinical_text(practice.get("observaciones"))
        tipo_clase = practice.get("tipo_clase")
        bucket = classify_detail_bucket(tipo_nombre, observacion)

        if tipo_nombre:
            if tipo_clase == 3:
                procedimientos.append(tipo_nombre)
            elif tipo_clase == 2:
                interconsultas.append(tipo_nombre)
            else:
                estudios.append(tipo_nombre)

        if bucket == "med":
            detalle_medicacion.append(observacion or tipo_nombre)
        elif bucket == "lab":
            detalle_laboratorio.append(observacion or tipo_nombre)
        elif bucket == "img":
            detalle_imagenes.append(observacion or tipo_nombre)
        elif bucket == "pq":
            detalle_pq.append(observacion or tipo_nombre)
        elif observacion and tipo_clase != 3:
            observaciones.append(observacion)

    prescripciones = unique_preserve_order(
        [normalize_text(row.get("prescripcion")) for row in prescriptions if normalize_text(row.get("prescripcion"))]
    )
    procedimientos_limpios = unique_preserve_order(procedimientos)
    interconsultas_limpias = unique_preserve_order(interconsultas)
    estudios_limpios = unique_preserve_order(estudios)
    observaciones_limpias = unique_preserve_order(observaciones)
    detalle_medicacion_limpio = unique_preserve_order(detalle_medicacion + prescripciones)
    detalle_laboratorio_limpio = unique_preserve_order(detalle_laboratorio)
    detalle_imagenes_limpio = unique_preserve_order(detalle_imagenes)
    detalle_pq_limpio = unique_preserve_order(detalle_pq)

    plan_general = procedimientos_limpios + interconsultas_limpias + estudios_limpios

    resultados = observaciones_limpias[:]
    for candidate in (
        base_row.get("datosEnfermeria"),
        base_row.get("evolucionEnfermeria"),
        base_row.get("evolucionMedica"),
        base_row.get("observaciones"),
    ):
        text = clean_clinical_text(candidate)
        if text:
            resultados.append(text)

    inyectables = []
    for text in detalle_medicacion_limpio + procedimientos_limpios:
        lowered = normalize_text(text).lower()
        if any(token in lowered for token in ("inyect", "amp", " ev", " im", "intramus", "endoven")):
            inyectables.append(text)

    return {
        "inyectable": split_lines(inyectables, 200),
        "plan_atencion": split_lines(plan_general, 250),
        "cuales_1": split_lines(detalle_medicacion_limpio, 120),
        "cuales_2": split_lines(detalle_laboratorio_limpio, 120),
        "cuales_3": split_lines(detalle_imagenes_limpio, 120),
        "resultados_1": split_lines(observaciones_limpias, 120),
        "resultados_2": split_lines(resultados, 250),
        "prescripciones": split_lines(detalle_pq_limpio, 250),
    }


def build_dataset(source_sqlite_path, target_sqlite_path):
    source_path = Path(source_sqlite_path).resolve()
    source_conn = sqlite3.connect(f"file:{source_path}?mode=ro&immutable=1", uri=True)
    source_cursor = source_conn.cursor()

    target_conn = sqlite3.connect(target_sqlite_path)
    target_cursor = target_conn.cursor()

    table_registros = resolve_table(source_cursor, "registros")
    table_triage = resolve_table(source_cursor, "triage", required=False)
    table_pacientes = resolve_table(source_cursor, "pacientes")
    table_profesionales = resolve_table(source_cursor, "profesionales", required=False)
    table_usuarios = resolve_table(source_cursor, "usuarios", required=False)
    table_obras_sociales = resolve_table(source_cursor, "obras_sociales", required=False)
    table_practicas = resolve_table(source_cursor, "practicas", required=False)
    table_tipos = resolve_table(source_cursor, "tipo_practicas", required=False)
    table_prescripciones = resolve_table(source_cursor, "prescripciones", required=False)
    table_clasificaciones = resolve_table(source_cursor, "clasificaciones", required=False)
    table_diag_cie10 = resolve_table(source_cursor, "diag_cie10", required=False)
    table_sys_cie10 = resolve_table(source_cursor, "sys_cie10", required=False)

    pacientes = load_patients(source_cursor, table_pacientes)
    profesionales = load_professionals(source_cursor, table_profesionales)
    usuarios = load_lookup(source_cursor, table_usuarios, "idUsuario")
    user_last_name_index = build_last_name_indexes(usuarios)
    obras_sociales = load_lookup(source_cursor, table_obras_sociales, "idObraSocial")
    clasificaciones = load_lookup(source_cursor, table_clasificaciones, "id")
    triage = load_latest_triage(source_cursor, table_triage)
    practicas = load_practices(source_cursor, table_practicas, table_tipos)
    prescripciones = load_prescriptions(source_cursor, table_prescripciones)
    cie10_rows = load_cie10_rows(source_cursor, table_diag_cie10, table_sys_cie10)

    source_cursor.execute(f"SELECT * FROM {table_registros}")
    registros = fetch_rows(source_cursor)

    target_cursor.execute("DROP TABLE IF EXISTS planilla_guardia")
    target_cursor.execute(
        """
        CREATE TABLE planilla_guardia (
            atencion_id INTEGER PRIMARY KEY,
            fecha_ingreso_iso TEXT,
            fecha_egreso_iso TEXT,
            fecha TEXT,
            hora_ingreso TEXT,
            hora_egreso TEXT,
            apellido_nombre TEXT,
            edad TEXT,
            dni TEXT,
            obra_social TEXT,
            afiliado_numero TEXT,
            historia_clinica TEXT,
            medico TEXT,
            enfermeria TEXT,
            clasificacion TEXT,
            ta TEXT,
            temperatura TEXT,
            pulso TEXT,
            saturacion TEXT,
            motivo_consulta TEXT,
            inyectable TEXT,
            plan_atencion TEXT,
            cuales_1 TEXT,
            cuales_2 TEXT,
            cuales_3 TEXT,
            resultados_1 TEXT,
            resultados_2 TEXT,
            prescripciones TEXT,
            diagnostico_egreso TEXT,
            check_e INTEGER NOT NULL DEFAULT 0,
            check_sng INTEGER NOT NULL DEFAULT 0,
            check_o INTEGER NOT NULL DEFAULT 0,
            check_inm INTEGER NOT NULL DEFAULT 0,
            check_h INTEGER NOT NULL DEFAULT 0,
            check_med INTEGER NOT NULL DEFAULT 0,
            check_lab INTEGER NOT NULL DEFAULT 0,
            check_img INTEGER NOT NULL DEFAULT 0,
            check_pq INTEGER NOT NULL DEFAULT 0,
            check_ob INTEGER NOT NULL DEFAULT 0
        )
        """
    )

    insert_sql = """
        INSERT INTO planilla_guardia (
            atencion_id, fecha_ingreso_iso, fecha_egreso_iso, fecha, hora_ingreso, hora_egreso,
            apellido_nombre, edad, dni, obra_social, afiliado_numero, historia_clinica, medico,
            enfermeria,
            clasificacion, ta, temperatura, pulso, saturacion, motivo_consulta, inyectable,
            plan_atencion, cuales_1, cuales_2, cuales_3, resultados_1, resultados_2,
            prescripciones, diagnostico_egreso, check_e, check_sng, check_o, check_inm,
            check_h, check_med, check_lab, check_img, check_pq, check_ob
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
    """

    rows_to_insert = []

    for registro in registros:
        patient = pacientes.get(registro.get("historia")) or {}
        professional = profesionales.get(("prof_id", registro.get("medicoResponsable"))) or {}
        triage_row = triage.get(registro.get("id")) or {}
        practice_rows = practicas.get(registro.get("id"), [])
        prescription_rows = prescripciones.get(registro.get("id"), [])
        registro_cie10_rows = cie10_rows.get(registro.get("id"), [])
        obra_social = obras_sociales.get(patient.get("idObraSocial")) or {}
        clasificacion = clasificaciones.get(registro.get("clasificacion")) or clasificaciones.get(triage_row.get("idClasificacion")) or {}

        checkbox_values = derive_checkbox_values(practice_rows, prescription_rows)
        plan_text = build_plan_text(practice_rows, prescription_rows, registro)

        apellido = normalize_text(patient.get("apellido"))
        nombre = normalize_text(patient.get("nombre"))
        apellido_nombre = " ".join(part for part in (apellido, nombre) if part)

        fecha_ingreso = parse_datetime(registro.get("ingreso_fechaHora"))
        fecha_egreso = parse_datetime(registro.get("egreso_fechaHora"))

        rows_to_insert.append(
            (
                registro.get("id"),
                fecha_ingreso.isoformat(sep=" ") if fecha_ingreso else "",
                fecha_egreso.isoformat(sep=" ") if fecha_egreso else "",
                format_date(registro.get("ingreso_fechaHora")),
                format_time(registro.get("ingreso_fechaHora")),
                format_time(registro.get("egreso_fechaHora")),
                apellido_nombre,
                compute_age(patient.get("fechaNacimiento"), registro.get("ingreso_fechaHora")),
                normalize_text(patient.get("numeroDocumento")),
                normalize_text(obra_social.get("nombre")),
                normalize_text(patient.get("numeroAfiliado")),
                normalize_text(patient.get("historiaClinica") or registro.get("historia")),
                display_name(professional.get("apellido"), professional.get("nombre")),
                resolve_nurse_name(
                    triage_row,
                    registro,
                    usuarios,
                    profesionales,
                    user_last_name_index,
                ),
                normalize_text(clasificacion.get("nombre")),
                normalize_text(triage_row.get("tensionArterial")),
                format_temperature(triage_row.get("temperatura")),
                normalize_text(triage_row.get("frecuenciaCardiaca")),
                normalize_text(triage_row.get("saturacionOxigeno")),
                normalize_text(registro.get("motivoConsulta")),
                plan_text["inyectable"],
                plan_text["plan_atencion"],
                plan_text["cuales_1"],
                plan_text["cuales_2"],
                plan_text["cuales_3"],
                plan_text["resultados_1"],
                plan_text["resultados_2"],
                plan_text["prescripciones"],
                build_diagnosis_text(registro, registro_cie10_rows),
                checkbox_values["e"],
                checkbox_values["sng"],
                checkbox_values["o"],
                checkbox_values["inm"],
                checkbox_values["h"],
                checkbox_values["med"],
                checkbox_values["lab"],
                checkbox_values["img"],
                checkbox_values["pq"],
                checkbox_values["ob"],
            )
        )

    target_cursor.executemany(insert_sql, rows_to_insert)
    target_cursor.execute("CREATE INDEX IF NOT EXISTS idx_planilla_guardia_fecha ON planilla_guardia(fecha_ingreso_iso)")
    target_conn.commit()
    source_conn.close()
    target_conn.close()

    print(f"Tabla planilla_guardia generada con {len(rows_to_insert)} atenciones.")


def parse_args():
    parser = argparse.ArgumentParser(
        description="Construye una tabla local orientada a imprimir la planilla de guardia."
    )
    parser.add_argument(
        "--source-db",
        default=str(SQLITE_DB),
        help="Base SQLite de entrada con las tablas espejo o tablas crudas ya sincronizadas.",
    )
    parser.add_argument(
        "--target-db",
        default=str(SQLITE_DB),
        help="Base SQLite donde se escribira la tabla planilla_guardia.",
    )
    return parser.parse_args()


def main():
    args = parse_args()
    build_dataset(args.source_db, args.target_db)


if __name__ == "__main__":
    main()
