#!/usr/bin/env bash
# probe-mp4.sh — mostra e confere a especificação REAL do arquivo exportado.
# O render mente; o arquivo não. Use depois de exportar, antes de entregar.
#
# Uso:
#   probe-mp4.sh peca.mp4                    # só imprime
#   probe-mp4.sh peca.mp4 1080x1920 30       # confere resolução e fps
# Precisa de: ffprobe.
set -euo pipefail
f="${1:?uso: probe-mp4.sh arquivo [LxA] [fps]}"; exp_res="${2:-}"; exp_fps="${3:-}"
q(){ ffprobe -v error -select_streams v:0 -show_entries "$1" -of csv=p=0 "$f" | head -1; }
w=$(q stream=width); h=$(q stream=height); codec=$(q stream=codec_name); pix=$(q stream=pix_fmt)
rate=$(q stream=r_frame_rate); dur=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$f")
fps=$(awk -v r="$rate" 'BEGIN{split(r,a,"/"); printf "%.4g", (a[2]+0)?a[1]/a[2]:a[1]}')
aud=$(ffprobe -v error -select_streams a:0 -show_entries stream=codec_name -of csv=p=0 "$f" | head -1)
printf '  %s: %sx%s  %s  %s  %s fps  %.2fs  áudio: %s\n' "$(basename "$f")" "$w" "$h" "$codec" "$pix" "$fps" "${dur:-0}" "${aud:-nenhum}"
fail=0
[ -n "$exp_res" ] && [ "${w}x${h}" != "$exp_res" ] && { echo "  ✗ resolução ${w}x${h} ≠ $exp_res"; fail=1; }
if [ -n "$exp_fps" ] && ! awk -v a="$fps" -v b="$exp_fps" 'BEGIN{d=a-b; exit !(d<0.5 && d>-0.5)}'; then echo "  ✗ fps $fps ≠ $exp_fps"; fail=1; fi
case "$f" in *.mp4) [ "$codec" = h264 ] || echo "  ⚠ codec $codec (não é h264: confirmar compatibilidade com a plataforma)";; esac
[ -n "$aud" ] || echo "  ⚠ sem trilha de áudio"
[ "$fail" -eq 0 ] && echo "  ✓ especificação OK" || exit 1
