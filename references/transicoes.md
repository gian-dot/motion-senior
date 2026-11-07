# Transições e cortes

Toda transição precisa de motivo. Ordem de preferência:

1. **Corte na ação / corte seco no acento** — o mais profissional e o mais subestimado. Corte no beat ou na tônica da fala, entre cenas de contraste. Corte seco é legítimo; o erro é corte sem ritmo.
2. **Match cut** — forma, cor, posição ou movimento iguais nos dois lados (o círculo do prato vira o círculo do mapa; a direção do movimento continua).
3. **Morph / transição contextual** — um elemento da cena A vira o da B (número → barra; texto → linha → gráfico). Mantém a orientação.
4. **Transição por matéria/luz** — fusão por papel rasgando, tinta, luz estourando, grão, foco. É a linguagem orgânica que o Gian pediu.
5. **Câmera contínua** — um "mundo" único em que a câmera viaja entre estações (pan, zoom-out para revelar).
6. **Whip pan** — 8–12 f com motion blur, direção coerente com a narrativa.
7. **Crossfade** — só para passagem de tempo ou memória. Nunca como padrão.

## Câmera como recurso de transição

Movimento de câmera é a cola mais forte entre cenas: o público sente continuidade mesmo com corte seco. Combinar com qualquer item acima.

- **Velocidade carregada pelo corte** — a câmera acelera no fim da cena A (push, pan, tilt) e a B começa já na mesma velocidade e direção, desacelerando. O corte fica escondido no pico de velocidade (com motion blur).
- **Push-through** — a câmera entra num elemento da cena A (o "0" do número, uma janela, uma pupila, a borda do recorte) até ele preencher a tela e virar o fundo da B.
- **Pull-out de revelação** — começa no detalhe e afasta até mostrar que ele estava dentro de outra coisa (foto dentro do jornal, mapa dentro do mapa).
- **Rotação / roll** — 5–20° de roll acelerando na saída e desfazendo na entrada; dá energia sem efeito de catálogo.
- **Pan / tilt em mundo contínuo** — as cenas são estações num mesmo plano (papel, mural, mapa); a câmera viaja entre elas com `power3.inOut` em 0,8–1,5 s.
- **Rack focus** — desfoca a camada da frente e foca a de trás, que passa a ser a próxima cena.
- **Dolly com parallax** — camadas em velocidades diferentes no movimento de passagem: a frente cruza a tela e "limpa" o quadro.
- **Câmera reativa** — micro-shake (2–6 px, seed fixa) ou pequeno punch-in de 2–4 % no impacto de um dado/SFX; não é transição, mas amarra o corte seguinte.

Regras de câmera: movimento motivado pelo conteúdo (aproximar = tensão/intimidade, afastar = contexto); nunca linear visível; um movimento principal por transição; direção coerente ao longo da peça (não alternar esquerda/direita sem motivo). Implementação: `hyperframes-keyframes` (punch-in, reframe, whip, match) e `hyperframes-animation/blueprints/camera-journey.md`.

Regras:
- Movimento de saída da cena A e de entrada da B se sobrepõem 0,2–0,4 s; a velocidade se conserva através do corte (sai rápido → entra rápido, mesma direção).
- Não usar transição "de catálogo" (cubos, páginas virando, glitch genérico) sem conceito.
- Começar a peça já em movimento: nada de fade-in do preto no primeiro frame, salvo intenção.
- SFX em toda transição.

Catálogo técnico de implementação: `hyperframes-animation/transitions/catalog.md` e `hyperframes-registry`.
