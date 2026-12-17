#!/usr/bin/env bash
# alfa-mov.sh — confere que um MOV/WebM transparente TEM canal alfa de verdade
# e que o primeiro e o último quadro estão vazios (a peça não "pisca" no corte).
#
# Uso: alfa-mov.sh peca.mov
# Precisa de: ffmpeg/ffprobe.
set -euo pipefail
f="${1:?uso: alfa-mov.sh arquivo.mov}"
pix=$(ffprobe -v error -select_streams v:0 -show_entries stream=pix_fmt -of csv=p=0 "$f" | head -1)
codec=$(ffprobe -v error -select_streams v:0 -show_entries stream=codec_name -of csv=p=0 "$f" | head -1)
dur=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$f")
echo "  $(basename "$f"): $codec  $pix  ${dur}s"
case "$pix" in *a*p*|yuva*|rgba*|bgra*|argb*|abgr*|ya*|gbrap*) ;; *) echo "  ✗ sem canal alfa (pix_fmt $pix): vai entrar com fundo no Premiere"; exit 1;; esac
ymax(){ # $1 = ponto de busca em segundos (-ss); lê o brilho máximo do alfa nesse quadro
  ffmpeg -loglevel error -ss "$1" -i "$f" -frames:v 1 -vf "alphaextract,scale=in_range=limited:out_range=full,format=gray,signalstats,metadata=print:file=-" -f null - 2>/dev/null \
    | sed -n 's/.*lavfi.signalstats.YMAX=//p' | head -1
}
last=$(awk -v d="$dur" 'BEGIN{t=d-0.1; if(t<0)t=0; printf "%.3f", t}')
first=$(ymax 0); end=$(ymax "$last"); mid=$(ymax "$(awk -v d="$dur" 'BEGIN{printf "%.3f", d/2}')")
echo "  alfa máximo → início: ${first:-?}  meio: ${mid:-?}  fim: ${end:-?}   (0 = vazio, 255 = opaco)"
fail=0
[ -n "$mid" ] && [ "$mid" -le 0 ] && { echo "  ✗ meio todo transparente: não tem nada desenhado?"; fail=1; }
[ -n "$first" ] && [ "$first" -gt 4 ] && echo "  ⚠ primeiro quadro NÃO está vazio: a peça vai aparecer de estalo no corte"
[ -n "$end" ] && [ "$end" -gt 4 ] && echo "  ⚠ último quadro NÃO está vazio: a peça vai ser cortada em seco"
[ "$fail" -eq 0 ] && echo "  ✓ canal alfa presente" || exit 1
