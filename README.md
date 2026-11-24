# Proyecto final DevOps - estudiante21

Desplegué una API de tareas (Flask) con su base de datos PostgreSQL usando Docker en el servidor de clase, y armé un script de seguridad y monitoreo.

API: http://178.128.14.98:8021/health

- `docker-compose.yml`: levanta `est21_api` (puerto 8021) y `est21_db` (sin puerto publicado, solo la API la alcanza).
- `seguridad.sh`: corre Gitleaks, Semgrep, Syft, Trivy y Hadolint (resultados en `reportes/`) y la función `monitorear` (resultado con fecha en `monitoreo.log`).
- `.env`: claves y configuración, no se sube a GitHub.

## Comandos que usé, en orden

1. `ssh estudiante21@178.128.14.98` para conectarme al servidor
2. `mkdir -p estudiante21`, `git clone <mi fork>`, `mv devops-final estudiante21/` y `cd` para organizar el proyecto
3. `ls` y `cat` para ver y leer archivos
4. `docker ps -a` para revisar contenedores existentes
5. `cp .env.example .env`, `sed -i` y `openssl rand -hex 12` para crear y configurar el `.env`
6. `docker compose config` y `docker compose up -d --build` para validar y desplegar
7. `docker ps | grep est21` y `curl http://localhost:8021/health` para verificar
8. `chmod +x seguridad.sh` y `./seguridad.sh` para dar permiso y ejecutar el script
9. `git status`, `git add`, `git commit -m`, `git add -f reportes/ monitoreo.log` y `git log --oneline` para el control de versiones

## Cómo ponerlo en marcha

`cp .env.example .env` (ajustar puerto 8021, `DB_HOST=postgres` y una clave), luego `docker compose up -d --build` y `curl http://localhost:8021/health`.
