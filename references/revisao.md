# Revisão antes de mostrar (olho de motion sênior)

Rodar em toda peça. Responder cada item olhando frames reais (snapshot / preview), não o código.

## 1. Auditoria automática

```bash
node ~/.claude/skills/hyperframes-animation/scripts/animation-map.mjs <composição> --out <composição>/.hyperframes/anim-map
```

Ler o `animation-map.json`: zonas mortas (nada se movendo > 1,5 s fora de hold intencional), staggers inconsistentes, eases `none` em movimento espacial, tweens que começam todos no mesmo frame.

Contrato técnico (de `hyperframes-core`): uma timeline raiz pausada em `window.__timelines`, sub-timelines não pausadas, nada de `Math.random`/`Date.now`/rede no render, layout pré-calculado, só transforms (`x`, `y`, `scale`, `rotation`) para movimento espacial. `npx hyperframes lint` e `check` passando.

## 2. Checklist de ofício

- [ ] Cada cena tem intenção escrita e um herói por momento.
- [ ] Mapa de tempo existe; holds de leitura respeitados (palavras ÷ 3 + 0,5 s).
- [ ] Nenhum ease default; entradas desaceleram, saídas aceleram, deslocamentos in-out.
- [ ] Durações variam conforme peso/distância; o ritmo alterna rápido/lento.
- [ ] Partes de um bloco chegam com drag de 2–4 f; blocos se sobrepõem (50–70 %).
- [ ] Movimento orgânico faz arco; reta só onde é mecânico de propósito.
- [ ] Antecipação nos movimentos grandes; follow-through ao parar.
- [ ] Nenhum elemento congela 100 %: moving hold, câmera respirando, grão.
- [ ] Transições motivadas (corte no acento, match, morph, matéria); crossfade só com motivo.
- [ ] Motion blur onde há velocidade; nada borrado parado.
- [ ] Cada movimento significativo tem SFX no frame certo; trilha baixa presente.
- [ ] Textura tier S: grão fino, uma luz, cor unificada entre foto real e IA.
- [ ] Imagens com subtexto, nada literal; texto integrado à imagem, sem faixa genérica.
- [ ] Gente em IA: atuação natural, sem pose.
- [ ] Área segura do formato respeitada (verticais: centro livre de topo/rodapé).

## 3. Teste dos três olhares

1. **Velocidade 1×, sem som:** a história se entende só pela imagem?
2. **Com som, olhos fechados:** o som conta o ritmo?
3. **Frame a frame nos cortes e impactos:** há frame vazio, pulo, elemento piscando, texto cortado?

Se algo falha, corrigir antes de mostrar. Ao apresentar ao Gian, dizer o que foi checado e o que não foi.
