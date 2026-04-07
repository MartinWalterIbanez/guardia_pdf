# Guardia PDF

Aplicación para generar e imprimir planillas de atención de guardia a partir de una base espejo local, tomando datos de `SIPS / SIntegralH` en modo solo lectura.

El proyecto permite:

- sincronizar un espejo SQLite local desde SQL Server sin modificar la base original
- construir una tabla derivada orientada a impresión (`planilla_guardia`)
- buscar atenciones por fechas o DNI desde una interfaz web
- ver una vista previa PDF antes de imprimir
- generar un PDF anidado con una o varias planillas, una detrás de la otra

## Premisa del proyecto

`SIntegralH` se usa solo para lectura.

Toda la transformación, búsqueda y generación de planillas se hace sobre una base local espejo:

- origen: SQL Server `SIntegralH`
- espejo local: `guardia_espejo.db`

## Estructura

- [`app/main.py`](/D:/guardia_project/app/main.py): API FastAPI y endpoints para búsqueda, vista previa e impresión
- [`app/index.html`](/D:/guardia_project/app/index.html): interfaz web
- [`etl/sync_espejo_guardia.py`](/D:/guardia_project/etl/sync_espejo_guardia.py): sincronización espejo desde SQL Server a SQLite
- [`etl/construir_planilla_guardia.py`](/D:/guardia_project/etl/construir_planilla_guardia.py): construcción de la tabla `planilla_guardia`
- [`pdf/generar_planillas_guardia_espejo.py`](/D:/guardia_project/pdf/generar_planillas_guardia_espejo.py): generación del PDF final
- [`Planilla_guardia_form.pdf`](/D:/guardia_project/Planilla_guardia_form.pdf): plantilla base de la planilla

## Requisitos

- Python 3.11 recomendado
- ODBC Driver 17 for SQL Server
- acceso de lectura a `SIntegralH`

## Instalación

Crear entorno virtual e instalar dependencias:

```powershell
python -m venv venv
.\venv\Scripts\activate
pip install -r requirements.txt
```

## Configuración

Crear un archivo `.env` o definir variables de entorno basadas en [` .env.example`](/D:/guardia_project/.env.example):

```env
SIPS_SQL_SERVER=YOUR_SERVER
SIPS_SQL_DATABASE=SIntegralH
SIPS_SQL_USER=YOUR_USER
SIPS_SQL_PASSWORD=YOUR_PASSWORD
SIPS_SQL_DRIVER=ODBC Driver 17 for SQL Server
```

## Flujo de trabajo

### 1. Sincronizar el espejo local

Lee `SIntegralH` y copia a `guardia_espejo.db` las tablas necesarias para el proyecto.

```powershell
.\venv\Scripts\python.exe etl\sync_espejo_guardia.py
```

### 2. Construir la tabla lista para imprimir

Genera `planilla_guardia` dentro de `guardia_espejo.db`.

```powershell
.\venv\Scripts\python.exe etl\construir_planilla_guardia.py --source-db guardia_espejo.db --target-db guardia_espejo.db
```

### 3. Levantar la interfaz web

```powershell
.\venv\Scripts\python.exe -m uvicorn app.main:app --host 127.0.0.1 --port 8000
```

Abrir:

[http://127.0.0.1:8000](http://127.0.0.1:8000)

## Qué se puede hacer desde la web

- buscar por intervalo de fechas
- buscar por DNI
- seleccionar una o varias atenciones
- ver una vista previa PDF
- generar un PDF anidado con varias planillas en un solo archivo

## Generación manual de PDF

### Una atención

```powershell
.\venv\Scripts\python.exe pdf\generar_planillas_guardia_espejo.py --atencion-id 379985
```

### Varias atenciones por rango

```powershell
.\venv\Scripts\python.exe pdf\generar_planillas_guardia_espejo.py --desde 2025-08-01 --hasta 2025-08-31
```

Los archivos se escriben en la carpeta `salidas/`.

## Datos que hoy completa la planilla

- datos del paciente
- fecha y horas de ingreso / egreso
- obra social y afiliado
- motivo de consulta
- signos vitales de triage
- prácticas y prescripciones clasificadas en los campos `Cual/es`
- diagnóstico de egreso con CIE10 cuando está disponible
- médico responsable
- enfermería, cuando puede resolverse desde usuario o referencias del registro

## Notas de funcionamiento

- la base original no se modifica
- el repositorio no incluye bases SQLite locales ni salidas generadas
- la lógica del PDF usa sobreimpresión sobre la plantilla, no edición directa del formulario
- el mapeo clínico de algunas categorías se hace por reglas heurísticas y puede ajustarse según necesidad

## Archivos que no se suben al repo

Se excluyen mediante `.gitignore`:

- `guardia.db`
- `guardia_espejo.db`
- `venv/`
- `salidas/`
- `planillas_generadas/`
- archivos auxiliares generados

## Estado actual

El proyecto ya permite:

- sincronizar un espejo real desde `SIntegralH`
- construir una base de impresión estable
- buscar atenciones desde navegador
- generar PDF individual o anidado
- corregir diagnóstico CIE10 y firmas de médico / enfermería en casos validados contra salidas reales de SIPS
