# Revisão antes de mostrar (olho de motion sênior)

Rodar em toda peça. Responder cada item olhando frames reais (snapshot / preview), não o código.

## 1. Auditoria automática

```bash
node ~/.claude/skills/hyperframes-animation/scripts/animation-map.mjs <composição> --out <composição>/.hyperframes/anim-map
```

Ler o `animation-map.json`: zonas mortas (nada se movendo > 1,5 s fora de hold intencional), staggers inconsistentes, eases `none` em movimento espacial, tweens que começam todos no mesmo frame.

Contrato técnico (de `hyperframes-core`): uma timeline raiz pausada em `window.__timelines`, sub-timelines não pausadas, nada de `Math.random`/`Date.now`/rede no render, layout pré-calculado, só transforms (`x`, `y`, `scale`, `rotation`) para movimento espacial. `npx hyperframes lint` e `check` passando.

## 1b. Folha de contato (olhar a peça inteira, não três quadros)

```bash
bash ~/.claude/skills/motion-senior/scripts/contact-sheet.sh --video peca.mp4 folha.png 8
```

Olhar a folha toda: algum quadro funcionaria como slide parado? A maior parte do quadro está vazia? Dois quadros seguidos só diferem na opacidade? Texto cortado ou fora da área segura? Dígito errado? Dado de notícia errado não é perdoável; 1 px é.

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
- [ ] Spec de `direcao.md` preenchida e obedecida: ≤ 2 curvas, durações em múltiplos da unidade-base, uma só família de transição, stagger igual em todo grupo.
- [ ] Regra do 1/3 (distância e simultaneidade) e um único "uau".
- [ ] Números: sem overshoot, parados ≥ 0,5 s, legenda depois da contagem.
- [ ] Fundo e cor vindos do assunto/marca, não do padrão de IA (ver "Cara de IA" abaixo).

## 3. Teste dos três olhares

1. **Velocidade 1×, sem som:** a história se entende só pela imagem?
2. **Com som, olhos fechados:** o som conta o ritmo?
3. **Frame a frame nos cortes e impactos:** há frame vazio, pulo, elemento piscando, texto cortado?

Se algo falha, corrigir antes de mostrar. Ao apresentar ao Gian, dizer o que foi checado e o que não foi.

## 4. Cara de IA (o filme que todo agente faz por padrão)

Fundo azul-marinho ou preto, acento azul/roxo/neon com brilho, diagrama pequeno no meio, frase embaixo, número de passo no canto ("01 / 05"), barra de progresso. Cada um desses lê como "gerado". Para fugir:

- **Fundo e cor vêm do assunto e da marca** (design system NINJA/342/afluente), não do padrão. Claro por padrão; escuro só com motivo.
- **O assunto preenche o quadro:** ~80 % da largura; rótulo pequeno ao lado.
- **Sem cromo:** nada de numeração de passo, etiqueta de canto, barra de progresso, glow.
- **Poucas palavras:** ~6 por batida, grandes, ao lado da ação; sem frase narrando cada passo.
- **O movimento segue e atravessa o corte:** o que chegou continua trabalhando enquanto o próximo entra, e um elemento vira o começo do plano seguinte em vez de fade para outro layout.

## 5. Depois de exportar: conferir o arquivo real

O render mente; o arquivo não. Isto é para peça exportada fora da Máquina (a Máquina já tem a própria conferência na Revisão).

```bash
bash ~/.claude/skills/motion-senior/scripts/probe-mp4.sh peca.mp4 1080x1920 30   # resolução, codec, fps, duração, áudio
bash ~/.claude/skills/motion-senior/scripts/alfa-mov.sh peca.mov                   # tem alfa? primeiro/último quadro vazios?
```
