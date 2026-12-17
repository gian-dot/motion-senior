#!/usr/bin/env bash
# contact-sheet.sh — monta uma folha de contato a partir de imagens ou de um vídeo.
#
# Uso:
#   contact-sheet.sh folha.png quadro1.png quadro2.png ...   # lado a lado (mesma altura)
#   contact-sheet.sh --video peca.mp4 folha.png [N]           # N quadros espaçados (padrão 8), em grade
# Precisa de: ffmpeg/ffprobe. Rode do projeto onde está a peça.
set -euo pipefail
if [ "${1:-}" = "--video" ]; then
  mp4="${2:?uso: contact-sheet.sh --video peca.mp4 folha.png [N]}"; out="${3:?faltou o arquivo de saída}"; n="${4:-8}"
  dur=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$mp4")
  fps=$(awk -v d="$dur" -v n="$n" 'BEGIN{printf "%.6f", n/d}')
  cols=4; [ "$n" -le 4 ] && cols="$n"; rows=$(( (n + cols - 1) / cols ))
  ffmpeg -y -loglevel error -i "$mp4" -vf "fps=$fps,scale=480:-2,tile=${cols}x${rows}:padding=6:color=0x222222" -frames:v 1 "$out"
  echo "  ✓ folha de contato ($n quadros de ${dur}s) → $out"
  exit 0
fi
out="${1:?uso: contact-sheet.sh folha.png quadro.png [quadro.png ...]}"; shift
[ "$#" -ge 1 ] || { echo "precisa de ao menos um quadro"; exit 1; }
if [ "$#" -eq 1 ]; then cp "$1" "$out"; else
  inputs=(); for f in "$@"; do inputs+=(-i "$f"); done
  ffmpeg -y -loglevel error "${inputs[@]}" -filter_complex "hstack=inputs=$#" "$out"
fi
echo "  ✓ folha de contato ($# quadro(s)) → $out"
