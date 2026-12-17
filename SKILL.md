---
name: motion-senior
description: Use quando for animar, montar ou revisar qualquer peça de motion, vídeo com IA ou composição HyperFrames do Gian (NINJA, afluentes, 342, clientes) — entradas de texto, contadores, cenas, transições, câmera sobre still de IA, image-to-video — ou quando o resultado parecer duro, robótico, genérico, "cara de template", "cara de IA", lento, apressado ou sem peso.
---

# Motion sênior

## Visão geral

Camada de **ofício** por cima das skills técnicas (`hyperframes-core`, `hyperframes-animation`). Elas dizem *como* mover em código; esta diz *quanto, quando e por quê*, como um motion designer com 15 anos de After Effects decidiria no graph editor.

Princípio central: **movimento é atuação, não decoração.** Todo elemento tem peso, intenção e um motivo para entrar, ficar e sair. Se não dá para dizer o motivo em uma frase, o movimento sai.

## Quando usar

- Antes de animar qualquer coisa: preencher a spec de `references/direcao.md`.
- Antes de escrever qualquer timeline GSAP / keyframe / prompt de image-to-video.
- Ao revisar uma composição pronta antes de mostrar ao Gian.
- Não substitui o design system (kit-ninja, 342, afluentes) nem `estilo-sem-nome`: aplica-se *junto* com eles.

## O fluxo (sempre nessa ordem)

0. **Direção** — preencher a spec da peça (`references/direcao.md`): 3 adjetivos, uma célula de tom, no máximo 2 curvas, unidade-base de tempo, família de transição, stagger, orçamento de intensidade. Decidir também o que *não* se move.
1. **Intenção** — uma frase por cena: o que o público deve sentir/entender e onde o olho deve estar. Um herói por momento.
2. **Layout parado** — composição estática aprovada (lint/check, style frame) antes de animar.
3. **Mapa de tempo** — escrever a tabela da cena: elemento → entra (s) → assenta (s) → hold → sai. Conferir leitura e ritmo (ver números abaixo) antes de codar.
4. **Curvas** — escolher ease por *função* (entrada desacelera, saída acelera, deslocamento em tela é in-out). Nunca deixar o default.
5. **Camadas de vida** — overlap, drag de 2–4 frames entre partes, moving hold, câmera respirando, grão, motion blur onde há velocidade.
6. **Som** — cada movimento significativo tem SFX ou cai num acento da trilha.
   Se a tarefa for só o script (sem layout nem áudio no escopo), ainda assim marcar no código onde cai cada SFX (`// SFX: impacto`) e assumir o layout descrito.
7. **Revisão** — rodar o checklist de `references/revisao.md` (inclui o `animation-map` e a folha de contato) e só então mostrar. Depois de exportar, conferir o arquivo real com `scripts/`.

## Referência rápida (30 fps)

| Coisa | Valor de partida |
|---|---|
| Micro (pulso, ícone, sublinhado) | 6–10 f · 0,2–0,33 s |
| Texto / card entrando | 14–22 f · 0,45–0,75 s |
| Elemento grande / tela cheia | 20–30 f · 0,7–1,0 s |
| Saída | 60–75 % da duração da entrada, ease-in |
| Câmera / push lento | 2–6 s, in-out suave; push de 3–8 % de escala por plano |
| Stagger | letra 0,02–0,035 · palavra 0,05–0,08 · linha 0,1–0,15 · card 0,08–0,12 s |
| Overlap entre blocos | próximo começa com o anterior em 50–70 % |
| Hold de leitura | nº de palavras ÷ 3 + 0,5 s (mínimo 1,2 s) |
| Overshoot | 3–8 % de escala, no máximo 1 retorno visível |
| Entrada padrão | `power3.out` (sério) / `expo.out` (urgente) — AE: influência 75–90 % na chegada. Tabela "ease pelo tom" no timing |
| Deslocamento em tela | `power2.inOut` / `power3.inOut` |
| Saída padrão | `power2.in` / `power3.in` |
| Distância × duração | duração ≈ base × (distância/base)^0,5: dobrar a distância não dobra o tempo |
| Regra do 1/3 | nenhum elemento percorre mais de 1/3 da tela sem keyframe intermediário; com 3+ elementos, no máximo 1/3 em movimento ao mesmo tempo |
| Número | sem overshoot, parado ≥ 0,5 s depois de assentar; legenda do número entra depois da contagem terminar |
| "Uau" | um por peça; o segundo cancela o primeiro |
| Elástico / back | só em elemento pequeno e lúdico: `back.out(1.4–1.7)`. Nunca em texto político sério |

Tabelas completas, conversão AE ↔ cubic-bezier ↔ GSAP e grade de BPM em `references/timing-e-curvas.md`.

## Arquivos de apoio

| Preciso de… | Ler |
|---|---|
| Os 12 princípios + 20 de UI traduzidos para motion graphics, com números | `references/principios.md` |
| Durações, curvas, stagger, ritmo, beat grid | `references/timing-e-curvas.md` |
| Naturalidade em IA: still animado, câmera, image-to-video, textura | `references/naturalidade-ia.md` |
| Transições e cortes motivados | `references/transicoes.md` |
| Repertório visual, estéticas nomeadas, onde buscar referência | `references/repertorio-visual.md` |
| Spec de linguagem de movimento, brief, notas por plano, mapa de energia | `references/direcao.md` |
| Lógica própria de grafismo sobre fala, gráfico/número e infográfico | `references/tipos-de-peca.md` |
| Checklist de revisão antes de entregar | `references/revisao.md` |
| Folha de contato, conferir o arquivo exportado e o canal alfa | `scripts/` (`contact-sheet.sh`, `probe-mp4.sh`, `alfa-mov.sh`) |

## Sinais de motion amador — parar e corrigir

- Tudo com a mesma duração e o mesmo ease → sem ritmo.
- Fade + subida de 40 px em tudo ("cadeia de fadeIn").
- Elemento que chega e congela 100 % parado.
- Todas as partes começam e terminam no mesmo frame (sem overlap/drag).
- Movimento em linha reta onde algo orgânico faria arco.
- Bounce/elástico em conteúdo sério.
- Texto saindo antes de dar tempo de ler.
- Câmera travada sobre foto/still de IA; ou zoom linear (`ease: "none"`) visível.
- Crossfade como transição padrão.
- Movimento sem som.
- Cada plano com uma linguagem diferente (ease, unidade de tempo ou transição mudando sem motivo) → faltou a spec de `direcao.md`.
- Dois "uau" na mesma peça, ou dois elementos disputando o olho no mesmo quadro.
- Número com overshoot, ou legenda lendo enquanto o contador ainda mexe.

Qualquer um desses na revisão = voltar ao passo 3.
