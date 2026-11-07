# Naturalidade: still de IA, image-to-video e textura

O que entrega "cara de IA" e "cara de template" é a perfeição: câmera travada, movimento linear, tudo nítido, luz uniforme, gente posando. Naturalidade vem de imperfeição *controlada e determinística*.

## Câmera sobre still / colagem

- **Nunca travada.** Todo plano parado tem push-in ou drift: 3–8 % de escala ao longo do plano, `sine.inOut` ou `power1.inOut`.
- **Parallax em 3 camadas** (fundo / meio / frente): velocidades relativas 0,4 / 0,7 / 1,0. Separar o still em camadas (recorte do sujeito) vale mais que qualquer efeito.
- **Câmera na mão sutil:** ruído determinístico (seed fixa, função do tempo), amplitude 2–6 px, rotação ≤ 0,3°, frequência 0,3–0,8 Hz. Nunca `Math.random`.
- **Rack focus / profundidade:** blur 0–6 px animado entre camadas no momento em que o foco narrativo muda.
- Movimentos de câmera motivados: aproximar = intimidade/tensão; afastar = contexto/revelação (zoom em camadas tipo mapa de Turgot: cada aproximação revela outro nível).

## Image-to-video (Kling, Veo, Seedance etc.)

- Direção de ator no prompt (ver memória "direção de ator em IA"): intenção, respiração, microexpressão, tempo do gesto, olhar. Nada de sorriso para a câmera, gesto grande ou pose.
- Uma ação por plano, descrita beat a beat. Movimento de câmera descrito em linguagem de cinema (dolly in lento, handheld leve, travelling lateral).
- 2 takes por plano; escolher o mais verdadeiro, não o mais bonito.
- Cortar antes de a IA "derreter": usar os melhores 2–4 s do take. Entrar no plano já em movimento (corte na ação).
- Look de película vem da pós (film.py), não do prompt.

## Textura e acabamento (régua tier S)

- **Grão fino** animado por frame (seed por frame), opacidade 3–6 %, tamanho de 65 mm / ISO 800. Nunca erosão grosseira sobre texto.
- **Motion blur** só onde há velocidade (whip, card voando, número batendo): obturador 180°. Ver `hyperframes-animation/references/motion-blur.md`.
- Vinheta leve (≤ 15 %), halação/bloom suave em altas luzes de foto, aberração cromática só em transições rápidas e ≤ 1 px parado.
- Uma luz coerente: sombras dos recortes na mesma direção.
- Cor: grade unificando foto real + IA (mesmo preto, mesmo branco, mesmo grão) para as imagens "se misturarem".

## Tipografia orgânica

- Lettering à mão: desenhar o traço (stroke-dashoffset) na velocidade de uma mão real — mais rápido nas retas, mais lento nas curvas, com micro-pausas entre letras (0,03–0,08 s).
- Texto dentro da imagem (projetado, impresso, recortado em papel) em vez de faixa/legenda genérica sobre a imagem.
- Kerning e posição com leve imperfeição nas colagens (rotação 0,5–2°, deslocamento 2–6 px), sempre fixos (seed), nunca tremendo.
