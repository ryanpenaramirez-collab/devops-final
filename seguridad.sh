#!/bin/bash
# DevSecOps y monitoreo - estudiante21

REPORTES="reportes"
IMAGEN="estudiante21-backend"
API_URL="http://localhost:8021/health"
LOG="monitoreo.log"

mkdir -p "$REPORTES"

escaneo() {
  echo "[1/5] Gitleaks: buscando secretos..."
  gitleaks detect --source . --report-format json --report-path "$REPORTES/gitleaks.json" --no-banner || true

  echo "[2/5] Semgrep: analisis estatico del codigo..."
  semgrep scan --config auto --json -o "$REPORTES/semgrep.json" app/ || true

  echo "[3/5] Syft: inventario de dependencias (SBOM)..."
  syft "docker:$IMAGEN" -o syft-json="$REPORTES/syft-sbom.json" || true

  echo "[4/5] Trivy: vulnerabilidades de la imagen..."
  trivy image --severity HIGH,CRITICAL --format json --output "$REPORTES/trivy.json" "$IMAGEN" || true

  echo "[5/5] Hadolint: buenas practicas del Dockerfile..."
  hadolint -f json Dockerfile > "$REPORTES/hadolint.json" || true
}

monitorear() {
  FECHA=$(date '+%Y-%m-%d %H:%M:%S')
  {
    echo "===== Monitoreo $FECHA ====="
    if curl -fs --max-time 5 "$API_URL" > /dev/null; then
      echo "API: responde OK"
    else
      echo "API: NO responde"
    fi
    echo "--- Estado de contenedores ---"
    docker ps -a --filter "name=est21_" --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
    echo "--- Ultimos logs de est21_api ---"
    docker logs --tail 5 est21_api 2>&1
    echo
  } | tee -a "$LOG"
}

case "$1" in
  escaneo) escaneo ;;
  monitorear) monitorear ;;
  *) escaneo; monitorear ;;
esac
