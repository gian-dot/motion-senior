# Princípios traduzidos para motion graphics

Base: os 12 princípios da Disney (Johnston & Thomas, *The Illusion of Life*, 1981), mais os princípios de motion de interface (Mockplus) e o que motion designers fazem no After Effects. Cada um vem com a tradução prática para tipografia, recortes, cards e câmera.

## Os 12 princípios

| Princípio | O que é | Como aplicar em motion graphics |
|---|---|---|
| **1. Comprimir e esticar** | Dá peso e elasticidade; o volume se conserva. | Em velocidade alta, `scaleX 1.06 / scaleY 0.95` (área ≈ constante) e volta a 1 ao assentar. Em impacto (carimbo, número batendo), 2–3 frames de squash. Sutil: ninguém deve "ver" o efeito. |
| **2. Antecipação** | Preparação antes da ação. | Recuo de 4–10 % na direção oposta por 4–8 f antes de um movimento grande (card recua antes de voar; palavra encolhe 3 % antes de explodir). Também narrativa: um respiro de silêncio/hold antes do dado principal. |
| **3. Encenação** | Clareza: o olho vai aonde você quer. | Um herói por momento. O resto escurece, desfoca, reduz ou para. Contraste de movimento: o que se move ganha atenção, então o secundário fica quase imóvel enquanto o herói age. |
| **4. Direto x pose a pose** | Frame a frame vs. poses-chave + intervalos. | Motion graphics é pose a pose: definir as poses (style frames) e deixar o ease interpolar. Use "direto" para coisas procedurais (partículas, ruído, rabisco à mão) via função pura do tempo. |
| **5. Continuidade e sobreposição** | Partes soltas continuam depois da parada; partes se movem em tempos diferentes. | Nunca mover um bloco como peça única: título, linha de apoio, sublinhado e foto chegam com 2–4 f de diferença (drag). Ao parar, o elemento "passa" 2–5 % e volta (follow-through). |
| **6. Slow in / slow out** | Mais frames perto das poses extremas. | Nada de `ease: "none"` em movimento visível (só em loops contínuos/procedurais). Curvas assimétricas: chegada longa e suave (influência 75–90 %), partida curta. |
| **7. Arcos** | Movimento natural é curvo. | Animar x e y com eases diferentes (x `power2.inOut`, y `power3.out`) produz arco; ou `motionPath`. Rotação leve (1–4°) acompanhando a trajetória. Linha reta = mecânico (use de propósito em UI/dados). |
| **8. Ação secundária** | Reforça a principal sem roubar a cena. | Sublinhado que se desenha depois do texto, sombra que acompanha, poeira/grão reagindo. Amplitude ≤ 30 % da ação principal. Se distrai, remover. |
| **9. Timing** | Número de frames = peso e emoção. | Leve = rápido, pesado = lento. Notícia dura: entradas firmes e curtas, holds longos. Celebração: ritmo mais rápido e saltado. Contraste de timing entre cenas é o que cria ritmo. |
| **10. Exagero** | Realismo puro parece morto. | Empurrar a pose-chave 10–20 % além do natural (escala, rotação, deslocamento) no momento de ênfase, e só nele. |
| **11. Desenho sólido** | Volume, peso, luz. | Recortes com sombra coerente com uma única luz; profundidade por camadas (parallax), blur de profundidade de campo nas camadas de trás. Evitar "gêmeos" (elementos espelhados idênticos). |
| **12. Apelo** | Carisma. | Formas e tipos com personalidade (lettering, recorte com borda irregular, papel), proporções intencionais, nada de layout centralizado padrão sem razão. |

## Princípios de interface úteis para vídeo (Mockplus, filtrados)

- **Revelação gradual** e **sequência**: a ordem de entrada é a ordem de leitura.
- **Transição contextual / morph**: o elemento da cena A *vira* o da cena B (miniatura que expande, número que vira barra). Mantém a orientação do público.
- **Parallax / camadas**: frente se move mais rápido que fundo (ver `naturalidade-ia.md`).
- **Escala e zoom** para hierarquia: o que cresce é o importante.
- **Movimento direcional**: a direção carrega sentido (esquerda→direita = avanço/tempo; de baixo = surgir; de cima = cair/peso).
- **Consistência**: um vocabulário de eases e durações por peça. Variar o *ritmo*, não o *dialeto*.
- **Loops sutis**: elementos em hold respiram (moving hold), nunca piscam.

## O que as fontes de produção ensinam (Column Five, Digital Artistry)

Roteiro → direção de arte → style frames → animação → revisão a cada etapa. Storyboard com timing antes de animar; keyframes nas poses; easing e intervalos; arcos; antecipação e follow-through; motion blur em objetos rápidos; iterar com revisão. Isso é o fluxo do `SKILL.md`.
