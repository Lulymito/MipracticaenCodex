#!/usr/bin/env bash
set -euo pipefail

# Script base para ejecutar el proyecto localmente.
# Este archivo NO instala dependencias ni usa red.
# Adáptalo según el lenguaje elegido para tu práctica.

echo "[INFO] Iniciando ejecución del proyecto..."

if [[ ! -d "src" ]]; then
  echo "[ERROR] No existe el directorio src/."
  exit 1
fi

if [[ -f "src/main.py" ]]; then
  echo "[INFO] Detectado src/main.py"
  echo "[INFO] Ejecutando prototipo en Python..."
  python3 src/main.py
elif [[ -f "src/main.c" ]]; then
  echo "[INFO] Detectado src/main.c"
  echo "[INFO] Compila manualmente, por ejemplo: gcc src/main.c -o main && ./main"
elif [[ -f "src/main.sh" ]]; then
  echo "[INFO] Detectado src/main.sh"
  echo "[INFO] Ejecuta manualmente, por ejemplo: bash src/main.sh"
elif [[ -f "src/main.s" ]]; then
  echo "[INFO] Detectado src/main.s (ARM64 Assembly)"
  echo "[INFO] Ensambla y ejecuta con herramientas apropiadas a tu entorno."
else
  echo "[WARN] No se encontró archivo principal en src/."
  echo "[WARN] Crea uno de estos archivos: main.py, main.c, main.sh o main.s"
fi

echo "[INFO] Proceso finalizado."
