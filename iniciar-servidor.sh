#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if ! command -v java >/dev/null 2>&1; then
  echo "[ERROR] No se encontro java. Instala Java 21 (Temurin) y agregalo al PATH."
  echo "Descarga: https://adoptium.net/temurin/releases/?version=21"
  exit 1
fi

JVER=$(java -version 2>&1 | awk -F '"' '/version/ {print $2; exit}')
JMAJOR=${JVER%%.*}
JMAJOR=${JMAJOR%%-*}
if [ "${JMAJOR:-}" != "21" ]; then
  echo "[ERROR] Se detecto Java ${JVER:-desconocido}. Este servidor necesita Java 21."
  echo "Descarga: https://adoptium.net/temurin/releases/?version=21"
  exit 1
fi

echo "Iniciando servidor con Java $JVER ..."
exec java @user_jvm_args.txt @libraries/net/neoforged/neoforge/21.1.268/unix_args.txt nogui
