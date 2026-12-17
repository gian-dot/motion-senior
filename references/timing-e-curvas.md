# Timing, curvas e ritmo

## Durações (30 fps; em 24 fps mantenha os segundos, em 60 fps idem)

| Tipo | Frames | Segundos | Notas |
|---|---|---|---|
| Micro: pulso, ícone, check, sublinhado | 6–10 | 0,2–0,33 | Pode usar `back.out(1.5)` se for lúdico |
| Palavra / linha de texto | 12–18 | 0,4–0,6 | Mais um stagger por palavra |
| Card, recorte, lower third | 16–22 | 0,55–0,75 | |
| Elemento de tela cheia, wipe, máscara grande | 20–30 | 0,7–1,0 | Distância maior pede mais tempo, mas não proporcional |
| Contador numérico | 30–60 | 1,0–2,0 | `power2.out`/`expo.out`; assentar 6–10 f antes da frase de apoio |
| Câmera (push, pan, travelling) | 60–180 | 2–6 | in-out suave; nunca linear visível |
| Whip / transição rápida | 8–12 | 0,27–0,4 | Com motion blur |
| Saída | 60–75 % da entrada | — | ease-in; pode ser mais simples que a entrada |

**Regra de distância:** dobrar a distância ≈ +30–40 % de tempo, não o dobro.
**Regra de tamanho/peso:** elemento maior/mais pesado = mais lento para arrancar e para parar.

## Curvas: AE ↔ cubic-bezier ↔ GSAP

| Função | After Effects (graph editor) | cubic-bezier | GSAP |
|---|---|---|---|
| Entrada firme e elegante (padrão) | saída 0–20 %, chegada 80–90 % | `0.16, 1, 0.3, 1` | `expo.out` |
| Entrada mais suave | chegada 70–75 % | `0.25, 1, 0.5, 1` | `power3.out` / `quart.out` |
| Deslocamento em tela | 60–70 % / 60–70 % | `0.65, 0, 0.35, 1` | `power3.inOut` |
| Deslocamento leve / câmera | 33–50 % / 33–50 % | `0.45, 0, 0.55, 1` | `power2.inOut` / `sine.inOut` |
| Saída | partida 70–85 %, chegada 0 % | `0.7, 0, 0.84, 0` | `power3.in` |
| Ênfase com overshoot | — | `0.34, 1.56, 0.64, 1` | `back.out(1.5)` |
| Material "emphasized decelerate" | — | `0.05, 0.7, 0.1, 1` | `expo.out` aproximado |

O "Easy Ease" padrão do AE (33 %) é o ponto de partida dos amadores. Profissional puxa a influência para 70–90 % no lado onde a coisa *chega*, deixando o gráfico de velocidade com um pico cedo e uma cauda longa.

**Gráfico de velocidade é o que importa.** Pico de velocidade logo no começo da entrada e cauda longa até zero = sensação de "chegou com intenção". Pico no meio = mecânico.

## Stagger

| O que | Intervalo | Ordem |
|---|---|---|
| Letras | 0,02–0,035 s | leitura, ou do centro para fora em título curto |
| Palavras | 0,05–0,08 s | leitura |
| Linhas | 0,1–0,15 s | leitura |
| Cards / ícones / itens de lista | 0,08–0,12 s | leitura, ou a partir do ponto de contato/origem |
| Grade grande | `stagger: { each: 0.03, from: "center", grid: "auto" }` | radial |

A extensão total do stagger não deve passar de ~40 % da duração do bloco; com muitos itens, encurte o `each` ou use `amount`.

## Overlap, drag e follow-through

- Blocos consecutivos: o próximo começa quando o anterior está em 50–70 % (`"<0.6"` ou `"-=0.25"`). Isso substitui a regra "nenhum corte seco" do Gemini: é sobreposição de *movimento*, não proibição de corte.
- Drag entre partes do mesmo bloco: 2–4 frames (0,07–0,13 s).
- Follow-through: depois de parar, 2–5 % além e volta, em 6–10 f, ou use `expo.out` com leve escala 1.02 → 1.

## Holds e leitura

- Hold mínimo de texto: palavras ÷ 3 + 0,5 s (mínimo 1,2 s). Dado/número com impacto: +0,5 s.
- Conta-se do momento em que **a última palavra assenta** até o início da saída. Se número e frase formam uma leitura só, somar as palavras dos dois e medir a partir do último a assentar. Se não cabe, encurtar a entrada (contador mais curto, stagger menor) — nunca o hold.

## Ease pelo tom

| Tom | Entrada | Movimento/hold | Saída |
|---|---|---|---|
| Sério, denúncia, luto | `power3.out` (chega firme, sem estalo) | `sine.inOut` lento | `power2.in` |
| Urgente, notícia, dado de impacto | `expo.out` | drift curto | `power3.in`, rápida |
| Celebração, convocação | `expo.out` + `back.out(1.4)` em elementos pequenos | mais movimento | `power3.in` + whip |
| Íntimo, poético (estilo-sem-nome) | `power2.out`/`sine.out` longos | quase parado, só câmera | dissolução por matéria |

## Contador seek-safe (HyperFrames)

```js
const c = { v: 0 }, el = document.querySelector(".num .n");
tl.to(c, { v: 33, duration: 1.4, ease: "expo.out",
  onUpdate: () => { el.textContent = Math.round(c.v).toLocaleString("pt-BR"); } }, 0.25);
// fonte com font-variant-numeric: tabular-nums para não tremer a largura
```
Estado inicial com `tl.set(..., 0)`; em `fromTo` posterior ao frame 0 usar `immediateRender: false`.
- Hold nunca é parado: drift de 1–3 % de escala ou 8–20 px ao longo do hold (`sine.inOut` ou linear muito lento), grão animado e câmera respirando.

## Distância, simultaneidade e número

- **Duração pela distância:** `duração ≈ base × (distância ÷ distância-base)^0,5`. Base 0,5 s a 200 px → 800 px dá 0,5 × √4 = 1,0 s. Meia-raiz impede que movimento longo vire arrastado e ainda dá mais tempo que o curto.
- **Regra do 1/3, distância:** nenhum elemento percorre mais de ~1/3 da tela sem keyframe intermediário (mudança de escala/opacidade, parada, curva). Deslize longo e contínuo parece "o template se mexeu", não "algo aconteceu".
- **Regra do 1/3, simultaneidade:** com 3+ elementos, no máximo ~1/3 em movimento ao mesmo tempo; o resto segura ou vira ambiente. Tudo junto é ruído sem foco.
- **Soma do stagger:** `total = (n − 1) × intervalo + duração de um item`. Se passa de ~0,8 s num grupo, encurtar o intervalo ou escalonar pela distância até a origem.
- **Número que o público lê:** sem overshoot; ease no *valor* (`expo.out`/`power3.out`), nunca linear (exceto relógio/ano); parado ≥ 0,5 s depois de assentar; a legenda entra depois da contagem terminar, não durante.

## Ritmo

- Alternar rápido/lento entre cenas e dentro da cena (tensão → liberação). Peça em que tudo tem o mesmo andamento é monótona, mesmo bem animada.
- Acentos (impactos, cortes, entradas-chave) caem na fala (sílaba tônica da palavra-chave) ou na batida.
- **Beat grid** (quando há trilha): `beat = 60 / BPM`. Em 120 BPM, 1 beat = 0,5 s = 15 f a 30 fps. Cortes e entradas em múltiplos de beat; micro-movimentos em ½ ou ¼ de beat. Helper: `const b = n => n * 60 / BPM;`.
- Fala manda mais que a batida em peça narrada: sincronizar com as deixas da transcrição (ver `sincroniza.py` no pipeline NINJA).

## Som × imagem

- O transiente do SFX cai no mesmo frame do impacto visual (ou 1 frame antes). Whoosh começa antes do pico de velocidade e termina no assentamento.
- Cada movimento significativo tem som; trilha baixa dá a dinâmica (régua tier S).

## Velocidade variável (speed ramp)

Em vídeo/IA: normal → acelera no movimento → desacelera no momento-chave (slow-in). Rampas de 6–12 f; nunca mudança brusca sem motivo.
