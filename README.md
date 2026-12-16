# SICA · Sistema de Inducción al Cargo

Aplicación web de Petrocasinos para programar y controlar la inducción al cargo de las personas que ingresan a la oficina principal: agenda por áreas, registro de asistencia y seguimiento por parte de Bienestar.

- **Plan del proyecto (AIDLC):** [docs/aidlc/AIDLC-P02.md](docs/aidlc/AIDLC-P02.md)
- **Metodología:** AIDLC-M01 v0.3 del Área de Sistemas
- **Stack:** Python 3.12+ · Django 6.1 · PostgreSQL en todos los ambientes (desarrollo, CI y producción)

## Puesta en marcha local

Requiere PostgreSQL instalado localmente. Crear el usuario `sica` y la base de desarrollo `SICA-DEV` (pide la clave del superusuario `postgres` y la nueva clave del usuario `sica`):

```powershell
& "C:\Program Files\PostgreSQL\19\bin\psql.exe" -U postgres -f docs/dev/crear-base-local.sql
```

Luego:

```powershell
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements-dev.txt
Copy-Item .env.example .env   # generar SECRET_KEY y poner la clave de sica en DATABASE_URL
.\.venv\Scripts\python.exe manage.py migrate
.\.venv\Scripts\python.exe manage.py runserver
```

Verificación de salud: <http://localhost:8000/health/> responde `{"status": "ok", "database": "ok"}`.

## Calidad

Lo mismo que ejecuta la integración continua (`.github/workflows/ci.yml`) en cada pull request:

```powershell
.\.venv\Scripts\ruff.exe check .
.\.venv\Scripts\ruff.exe format --check .
.\.venv\Scripts\python.exe manage.py check
.\.venv\Scripts\python.exe manage.py makemigrations --check --dry-run
.\.venv\Scripts\python.exe manage.py test
```

## Forma de trabajo

- Cada cambio nace de una **tarjeta** (issue con la plantilla «Tarjeta de cambio (AIDLC)») que debe cumplir **Ready** antes de construir.
- Ramas de ambiente: `dev` → `qa` → `prod`.
- Ramas cortas `feature/<issue>-<slug>` creadas desde `dev`; integración a `dev` solo por pull request, con revisión de una persona distinta del autor y CI en verde.
- Promoción `dev` → `qa` y `qa` → `prod` por pull request; a `prod` solo entra lo que tiene autorización P.
- Las liberaciones usan la plantilla «Liberación (AIDLC)» y requieren autorización P.
- **Datos:** no usar datos reales de empleados en desarrollo ni compartir `.env` o credenciales con asistentes de IA.

## Estructura

| Ruta | Contenido |
| --- | --- |
| `config/` | Configuración del proyecto Django (settings por variables de entorno) |
| `accounts/` | Modelo de usuario propio (`accounts.User`) |
| `core/` | Utilidades transversales; verificación de salud `/health/` |
| `docs/aidlc/` | Plan de proyecto y documentación AIDLC |
| `docs/dev/` | Scripts de apoyo para desarrollo (base de datos local) |
| `.github/` | Plantillas de tarjeta, liberación y pull request; CI |
