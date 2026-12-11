#!/usr/bin/env bash
set -euo pipefail

CV_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "${CV_DIR}/.." && pwd)"

if ! docker image inspect cv-builder >/dev/null 2>&1; then
  echo "==> [0/3] Construyendo imagen docker cv-builder..."
  docker build -t cv-builder -f "${CV_DIR}/Dockerfile.builder" "${CV_DIR}"
fi

echo "==> [1/3] Compilando cv.tex con docker cv-builder..."
if ! docker run --rm \
  --user "$(id -u):$(id -g)" \
  -e HOME=/tmp \
  -v "${CV_DIR}:/work" \
  cv-builder \
  sh -c "pdflatex -interaction=nonstopmode cv.tex >/dev/null && pdflatex -interaction=nonstopmode cv.tex >/dev/null"; then
  echo "==> Error al compilar cv.tex. Detalle de cv.log:" >&2
  grep -A 4 '^!' "${CV_DIR}/cv.log" >&2 || tail -n 30 "${CV_DIR}/cv.log" >&2
  exit 1
fi

echo "==> [2/3] Sincronizando con me/JuanSosa_CV.pdf..."
cp "${CV_DIR}/cv.pdf" "${ROOT_DIR}/me/JuanSosa_CV.pdf"

echo "==> [3/3] Limpiando archivos temporales de LaTeX..."
rm -f "${CV_DIR}"/cv.{aux,bcf,log,out,run.xml,synctex.gz,xdv} "${CV_DIR}/missfont.log" 2>/dev/null || true

echo "==> Compilacion y sincronizacion completada exitosamente."
