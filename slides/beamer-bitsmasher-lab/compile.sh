#!/bin/bash
set -euo pipefail

TEX_DIR="$(cd "$(dirname "$0")" && pwd)"
DST="${TEX_DIR}/slides.pdf"
cd "${TEX_DIR}"

rm -f slides.aux slides.log slides.out slides.toc slides.nav slides.snm slides.synctex.gz slides.vrb compile.log

echo "=== First pass ==="
pdflatex -interaction=nonstopmode slides.tex > compile.log 2>&1 || true
echo "=== Second pass ==="
pdflatex -interaction=nonstopmode slides.tex >> compile.log 2>&1 || true

rm -f slides.aux slides.log slides.out slides.toc slides.nav slides.snm slides.synctex.gz slides.vrb

if [ -f "${DST}" ]; then
  PAGES=$(pdfinfo "${DST}" 2>/dev/null | grep '^Pages:' | awk '{print $2}')
  BYTES=$(stat -c%s "${DST}" 2>/dev/null || stat -f%z "${DST}" 2>/dev/null)
  rm -f compile.log
  echo "OK: ${DST} — ${PAGES} pages, ${BYTES} bytes"
else
  echo "FAIL: PDF not found" >&2
  cat compile.log 2>/dev/null || true
  exit 1
fi
