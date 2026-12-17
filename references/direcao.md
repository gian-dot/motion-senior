# Direção: a linguagem de movimento da peça

Fazer **antes** do mapa de tempo. Direção é decidir o que *não* mover e fixar poucas regras que valem para a peça inteira. Consistência lê como confiança; variedade de dialeto lê como ruído. Varia-se o *ritmo*, não o *dialeto*.

(Ideia adaptada do `motion-art-direction` do iart-ai/motion-skills, MIT, reescrita para vídeo editorial.)

## 1. Brief de uma linha por item

Se algum item não tem resposta, a peça não está pronta para animar.

```
PEÇA:        <nome / título de trabalho>
PÚBLICO:     <quem vê e o que já sabe>
UMA MENSAGEM: <a única coisa que fica depois de ver>
PLATAFORMA:  <YouTube / Reels / Shorts — define formato, som, duração, área segura>
DURAÇÃO:     <segundos; menos tempo = menos ideias, não ideias mais rápidas>
CLIMA:       <exatamente 3 adjetivos, ex.: "firme, urgente, humano">
MARCA:       <design system (NINJA, 342, afluente), tipografia, regras de logo>
RESTRIÇÕES:  <o que precisa entrar / o que não pode>
REFERÊNCIA:  <1–3 links + o que tirar de cada um>
```

Os 3 adjetivos resolvem as dúvidas seguintes. "Firme, urgente, humano" já exclui bounce (não é firme) e snap frio (não é humano).

## 2. Tom da peça: uma célula só

| | Suave (orgânico) | Seco (preciso) |
|---|---|---|
| **Calmo** | Poético, íntimo, memória — eases longos, holds generosos, stagger largo | Dado, explicação, institucional — decidido, limpo, sem pressa |
| **Cinético** | Celebração, convocação, leve — overshoot pequeno, timing solto | Denúncia, urgência, notícia quente — cortes no acento, saída rápida |

Escolher uma célula e ficar nela. Misturar células dentro da mesma peça é a causa mais comum de "inconsistente". Cruza com a tabela "ease pelo tom" de `timing-e-curvas.md`.

## 3. A spec (uma escolha por linha)

Preencher, escrever no topo do mapa de tempo e obedecer em tudo. Exemplo para **denúncia / notícia quente** (cinético + seco):

| Propriedade | Escolha |
|---|---|
| Ease de entrada | `expo.out` (a única "in" da peça) |
| Ease de saída | `power3.in` (a única "out"; máximo 2 curvas no total, uma terceira precisa se justificar por escrito) |
| Ease de deslocamento | `power3.inOut` (conta como câmera/reposicionamento, não como terceira curva de entrada) |
| Unidade-base | 0,25 s (entrada 0,5 s = 2×, grande 0,75 s = 3×, micro 0,125 s = ½×) |
| Família de transição | corte seco no acento + whip com motion blur; nada de crossfade |
| Stagger | palavra 0,06 s, card 0,1 s, sempre em ordem de leitura |
| Orçamento de intensidade | deslocamento ≤ 1/3 da tela, escala 0,94→1, overshoot 0 % |
| Disciplina de hold | ≥ 0,5 s de quietude depois de cada acento; dado ≥ 1,0 s |

Variações rápidas por tom:

| Tom | Ease in/out | Base | Transição | Stagger | Intensidade |
|---|---|---|---|---|---|
| Calmo + suave (íntimo, poético) | `power2.out` / `sine.inOut` | 0,5–0,6 s | dissolução por matéria, câmera contínua | 0,1–0,15 s | deslocamento ≤ 16 px, sem overshoot |
| Calmo + seco (dado, explicação) | `power3.out` / `power2.in` | 0,4 s | match cut, morph; nunca "varrer" gráfico | 0,08 s | escala 0,96→1, overshoot ≤ 2 % |
| Cinético + suave (celebração) | `expo.out` + `back.out(1.4)` só em elemento pequeno / `power3.in` | 0,3 s | whip, push-through | 0,05–0,08 s | overshoot 3–8 %, follow-through visível |
| Cinético + seco (denúncia) | tabela acima | 0,25 s | corte no acento | 0,06 s | overshoot 0 % |

Regra: toda duração da peça é múltiplo (ou metade) da unidade-base. Duração fora da grade precisa de motivo (ex.: contador de 1,4 s para fechar numa frase).

## 4. Hierarquia: o que merece movimento

Rankear todo elemento e animar de cima para baixo, **parando cedo**.

| Camada | O que é | Como se move |
|---|---|---|
| **Herói** | A coisa de que o plano trata | Movimento mais claro, mais eased, cai no acento da fala ou da batida |
| **Apoio** | Contexto que ajuda o herói a pousar | Menor, mais rápido, sai do caminho; nunca compete |
| **Textura** | Fundo, grão, drift de câmera | Subliminar: lento, baixo contraste, sem corte duro |

(Correspondem a primário / secundário / ambiente. Ver "camadas de vida" no `SKILL.md`.) Dois elementos disputando o olho no mesmo quadro = direção falhou: rebaixar um para apoio.

## 5. Restrição: o que NÃO animar

- Não animar o quadro inteiro ao mesmo tempo: segurar uma âncora para o olho ter casa.
- Não animar a transição (wipe **e** giro **e** fade).
- Não pôr loop em texto que o público ainda está lendo.
- Não pôr overshoot em conteúdo sério, números ou dinheiro: parece brinquedo.
- **Um "uau" por peça.** Um segundo cancela o primeiro.

## 6. Notas por plano (dirigir a intenção, não os keyframes)

```
PLANO <n>  [0,0–0,0 s]
PROPÓSITO: <por que o plano existe, o que o público sente/entende>
HERÓI:     <o elemento; como entra e como pousa>
APOIO:     <elementos secundários; como cedem ao herói>
TEXTURA:   <comportamento ambiente, se houver>
TRANSIÇÃO ENTRADA/SAÍDA: <só da família escolhida>
ACENTO:    <palavra da fala ou batida em que o movimento principal cai>
NOTA:      <desvio deliberado da spec + motivo>
```

Exemplo (dado, calmo + seco):

```
PLANO 5  [12,0–15,0 s]
PROPÓSITO: Fazer o número principal ser lido e acreditado.
HERÓI:     Número sobe de 0 a 1.400.000 em 1,1 s, desacelerando: os últimos dígitos assentam devagar e parecem exatos.
APOIO:     Legenda do número entra só DEPOIS da contagem terminar (nunca ler enquanto o número mexe).
TEXTURA:   nenhuma. Quadro parado por 0,7 s: quietude vende precisão.
TRANSIÇÃO: dissolve vindo do gráfico de barras; dissolve para fora.
NOTA:      Valor final fica ≥ 0,5 s antes de qualquer saída. Sem overshoot em quantidade.
```

## 7. Mapa de energia

Esboçar a energia ao longo do tempo **antes** de cronometrar movimentos soltos:

```
energia
  ^            ____ pico (o único "uau")
  |          /     \
  |   build /       \ assenta
  |  /               \____ hold final
  |_/
  +----------------------------------> tempo
   abertura  build    pico    resolução
```

Aberta com energia baixa, sobe, um pico, assenta. Hold depois de sequência rápida faz o próximo movimento bater mais forte. Densidade de cortes é um botão: sobe para tensão, desce para gravidade. Silêncio e quietude são ferramentas de ritmo, não buracos a preencher.

## 8. Checagem de consistência (antes de mostrar)

- [ ] Brief completo; uma mensagem e exatamente 3 adjetivos.
- [ ] Tom em uma célula só.
- [ ] Spec preenchida, uma escolha por linha.
- [ ] No máximo 2 curvas principais na peça (entrada e saída), mais a de deslocamento.
- [ ] Toda duração é múltiplo da unidade-base (exceções com motivo).
- [ ] Só a família de transição escolhida aparece entre planos.
- [ ] Stagger idêntico em todas as revelações de grupo.
- [ ] Um herói por quadro; apoio não compete.
- [ ] Nenhum elemento percorre mais de 1/3 da tela sem keyframe intermediário (regra do 1/3).
- [ ] Com 3+ elementos, no máximo 1/3 em movimento ao mesmo tempo.
- [ ] Um único "uau".
- [ ] Números: sem overshoot, ≥ 0,5 s parados depois de assentar, legenda depois da contagem.

Qualquer "não" é defeito de direção, não preferência de acabamento: corrigir antes de polir.
