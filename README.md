# motion-senior

Skill para Claude Code que deixa animações e vídeos feitos com IA mais profissionais e naturais. Ela entra no trabalho como entraria um motion designer sênior de After Effects: decide timing, curvas, sobreposição, câmera, transições e textura, e revisa a peça antes da entrega.

Funciona em conjunto com as skills técnicas do [HyperFrames](https://github.com/heygen-com/hyperframes) (`hyperframes-core`, `hyperframes-animation`) e com o design system de cada marca.

## Instalação

```bash
git clone https://github.com/gian-dot/motion-senior.git ~/.claude/skills/motion-senior
```

## Conteúdo

| Arquivo | O que tem |
|---|---|
| `SKILL.md` | Fluxo (intenção → layout → mapa de tempo → curvas → camadas de vida → som → revisão), tabela de números e sinais de motion amador |
| `references/principios.md` | 12 princípios da Disney e princípios de motion de interface traduzidos para motion graphics |
| `references/timing-e-curvas.md` | Durações, conversão AE ↔ cubic-bezier ↔ GSAP, ease pelo tom, stagger, holds, beat grid, som × imagem, contador |
| `references/naturalidade-ia.md` | Câmera sobre still, parallax, image-to-video com direção de ator, textura |
| `references/transicoes.md` | Transições motivadas e câmera como recurso de transição |
| `references/repertorio-visual.md` | Fontes de referência e estéticas nomeadas |
| `references/direcao.md` | Brief, tom, spec de linguagem de movimento (no máximo 2 curvas, unidade-base, família de transição), hierarquia, restrição, notas por plano, mapa de energia |
| `references/tipos-de-peca.md` | Lógica própria de grafismo sobre fala (orador / overlay / cobertura e tempo por elemento), gráfico e número, infográfico |
| `references/revisao.md` | Checklist de revisão antes de entregar, folha de contato, "cara de IA", conferência do arquivo exportado |
| `scripts/contact-sheet.sh` | Folha de contato de um vídeo ou de quadros (precisa de ffmpeg) |
| `scripts/probe-mp4.sh` | Confere resolução, codec, fps, duração e áudio do arquivo exportado (ffprobe) |
| `scripts/alfa-mov.sh` | Confere que um MOV/WebM transparente tem alfa e começa e termina vazio |

## Créditos

A spec de linguagem de movimento, a regra do 1/3, o orçamento de tempo de gráficos e os scripts de verificação foram adaptados de [iart-ai/motion-skills](https://github.com/iart-ai/motion-skills) (MIT, © 2026 iart.ai), reescritos para vídeo editorial em português.
