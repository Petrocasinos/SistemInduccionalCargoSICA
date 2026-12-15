-- Crea el usuario y la base de datos de DESARROLLO de SICA en PostgreSQL local.
-- Convención del área: base "SICA-DEV" (como SIGTI-DEV / SIGTI-QA); usuario de aplicación "sica".
-- Ejecutar con un superusuario (psql pide su clave y luego la del usuario sica):
--   & "C:\Program Files\PostgreSQL\19\bin\psql.exe" -U postgres -f docs/dev/crear-base-local.sql
-- Después, poner la misma clave en DATABASE_URL del archivo .env
-- (o usar docs/dev/configurar-database-url.ps1).
-- CREATEDB es necesario para que `manage.py test` cree la base temporal de pruebas.
-- Solo para desarrollo: en producción el usuario no lleva CREATEDB.

\prompt 'Clave para el usuario sica: ' sica_password

CREATE ROLE sica WITH LOGIN CREATEDB PASSWORD :'sica_password';
CREATE DATABASE "SICA-DEV" OWNER sica ENCODING 'UTF8' TEMPLATE template0;

-- Si la base "SICA-DEV" ya existe (creada por otro usuario), en lugar del CREATE DATABASE:
--   ALTER DATABASE "SICA-DEV" OWNER TO sica;
