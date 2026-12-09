#!/usr/bin/env bash
# ============================================================================
# build_bab.sh — Kompilasi PDF terpisah untuk setiap bab novel "HA - Z"
#
# Pemakaian:
#   ./build_bab.sh          # semua bab (bab01--bab13)
#   ./build_bab.sh 3 7      # hanya Bab 3 dan Bab 7
#
# Hasil: pdf/bab01.pdf, pdf/bab02.pdf, ...
# File sementara disimpan di build/bab/ (diabaikan git).
# Tampil/tidaknya kotak [Kerangka Bab] mengikuti HA-Z.tex: bab yang di-include
# di antara \showoutlinefalse dan \showoutlinetrue akan disembunyikan.
# ============================================================================
set -euo pipefail
cd "$(dirname "$0")"

OUT_DIR="pdf"
TMP_DIR="build/bab"
mkdir -p "$OUT_DIR" "$TMP_DIR"

# Daftar bab yang kerangkanya disembunyikan (dibaca dari HA-Z.tex)
hidden=$(awk '
  /^[[:space:]]*\\showoutlinefalse/ { h = 1; next }
  /^[[:space:]]*\\showoutlinetrue/  { h = 0; next }
  h && match($0, /chapters\/bab[0-9]+/) { print substr($0, RSTART + 9, RLENGTH - 9) }
' HA-Z.tex)

if [ "$#" -gt 0 ]; then
  chapters=()
  for n in "$@"; do chapters+=("$(printf '%02d' "$((10#$n))")"); done
else
  chapters=()
  for f in chapters/bab[0-9][0-9].tex; do
    b=$(basename "$f" .tex); chapters+=("${b#bab}")
  done
fi

status=0
for nn in "${chapters[@]}"; do
  src="chapters/bab${nn}.tex"
  [ -f "$src" ] || { echo "Lewati: $src tidak ditemukan"; continue; }

  outline='\showoutlinetrue'
  if grep -qx "bab${nn}" <<<"$hidden"; then outline='\showoutlinefalse'; fi

  wrapper="$TMP_DIR/bab${nn}.tex"
  cat >"$wrapper" <<EOF
% Berkas pembungkus otomatis dari build_bab.sh — jangan disunting manual.
\documentclass[11pt,twoside,openany]{book}
\input{preamble}
${outline}
\begin{document}
\mainmatter
\setcounter{chapter}{$((10#$nn - 1))}
\input{chapters/bab${nn}}
\end{document}
EOF

  if TEXINPUTS=".:" latexmk -pdf -interaction=nonstopmode -halt-on-error \
       -outdir="$TMP_DIR" "$wrapper" >"$TMP_DIR/bab${nn}.build.txt" 2>&1; then
    cp "$TMP_DIR/bab${nn}.pdf" "$OUT_DIR/bab${nn}.pdf"
    warn=$(grep -cE '^! |Warning|Overfull|Underfull' "$TMP_DIR/bab${nn}.log" || true)
    echo "OK   $OUT_DIR/bab${nn}.pdf  (warning: $warn)"
  else
    echo "GAGAL bab${nn} — lihat $TMP_DIR/bab${nn}.log"
    status=1
  fi
done
exit $status
