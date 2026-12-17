# Tipos de peça: lógica própria de cada uma

Regras específicas por tipo. Valem *além* da spec de `direcao.md`. (Base: `talking-head-b-roll` e `chart-animation` do iart-ai/motion-skills, MIT, adaptadas.)

## A. Grafismo sobre fala (peça que entra em cima de quem fala)

A fala já está pronta: palavras e entrega são finais. A peça decide, para cada trecho, **o que a imagem mostra**. A voz nunca para; só a imagem muda. O vídeo de quem fala nunca é cortado nem movido: tudo que se cria é camada por cima, transparente onde o orador deve aparecer, opaca só onde o gráfico cobre.

### Três tratamentos por linha

| Tratamento | O que é | Quando usar |
|---|---|---|
| **Orador** | Só o vídeo, nada por cima | Abertura, opinião pessoal, emoção, chamada final |
| **Overlay** | Orador visível + camada transparente: palavra-chave, número contando, ícone, seta, logo, lista que se monta | A linha tem uma coisa concreta para ver *enquanto* o orador ainda vale ser visto |
| **Cobertura** | Cena opaca de quadro cheio esconde o orador, a voz continua | Números, comparações, processo em passos, como algo funciona, qualquer coisa com 3+ partes |

Dividir a transcrição em linhas (fim de frase ou oração), dar A/B/C com uma frase de motivo e dizer o que B ou C mostra. Depois checar o ritmo:

- Abrir no orador e fechar no orador.
- Nenhum trecho só de orador passa de ~8 s: quebrar com overlay ou cobertura.
- Cobertura dura ~3–8 s e volta ao orador entre uma e outra (senão vira slideshow com locução).
- Mudança de tratamento no limite da linha; revelação de overlay na palavra que ilustra.
- Menos tratamentos, mais claros, em vez de mudar a cada linha.
- Overlay fica nas bordas / terço de cima ou de baixo, **fora do rosto**; uma ideia por vez; sai quando a fala segue.
- Duas cenas que se encostam não deixam fresta do orador (um fiapo entre elas pisca).
- O texto do overlay é só 2–4 palavras que o orador diz, ou número/nome da transcrição. Não escrever a frase inteira, não inventar número, afirmação ou citação.
- Número que não bate com o resto da fala: provável erro da transcrição. Não botar na tela e avisar.

### Tempo por elemento (decidir elemento a elemento, não uma vez para tudo)

Registrar no plano: palavra falada, tempo, escolha de timing e motivo.

| Timing | Para quê | Regra |
|---|---|---|
| **Adiantar ~6 quadros** | Contexto que o olho pode se preparar: eixos, cards, estrutura do processo | Entra antes da palavra; não revela a resposta |
| **Cravar na palavra** | Fato novo: valor, porcentagem, preço, posição, valor final de gráfico | Legível/assentado **na** palavra ("30 %" assenta quando se diz "trinta") |
| **Esperar a revelação** | Punchline, negação, resposta guardada, conclusão | Só aparece na palavra que revela |

"A receita subiu 30 %": a estrutura do gráfico entra cedo; o 30 % fica legível e a barra final pousa juntos na palavra. Sincronizar é o dado estar legível/assentado, não só a animação ter começado. Valor já dito pode ficar na tela como contexto.

Cuidados: a saída de uma cena adiantada não pode esconder revelação sincronizada nem encurtar o hold de leitura (estender a cena e a vizinha se precisar). Tempo de palavra estimado pela transcrição não é exato ao quadro: **ouvir em volta das âncoras**. Pedido de sincronia exata = adiantamento zero.

### Verificação específica

- Cada cobertura esconde o orador por completo depois de entrar.
- Nenhum overlay invade a área do rosto.
- Nenhum texto fora do quadro nem em cima de outro; margem ≥ 3 % da borda (alguns players cortam).
- Fundo claro por padrão. Escuro só se a marca pedir ou o assunto morar no escuro (terminal, céu noturno, cinema). Neon sobre preto sem pedido é o clichê de toda peça de IA.
- Entrega: o filme final e a camada de grafismo **sozinha com alfa** (MOV ProRes 4444 para o Premiere), sempre conferida com `scripts/alfa-mov.sh`.

## B. Gráfico e número (dado em movimento)

O gráfico é o filme. Regras:

- **Todo valor é função pura do quadro/tempo.** Nada de transição de CSS ou timer de biblioteca dentro de render: tremem e dessincronizam com o seek do HyperFrames. D3 vale para escalas e formas (`scaleLinear`, `line()`), não para animar.
- **O ease vale para o valor, não só para a opacidade.** Barra, linha e número desaceleram até o valor final (`power3.out`/`expo.out`). Linear só em eixo de tempo contínuo (relógio, ano passando).
- **Número arredonda antes de formatar** (`toLocaleString("pt-BR")`) e usa `font-variant-numeric: tabular-nums` para a largura não pular.
- **O formato do dado decide o gráfico:** aceleração vira escada ou curva que dobra para cima; participação vira um todo se partindo; corrida vira barras trocando de lugar; um número só vira o número em tipo gigante com a coisa contada desenhada ao lado.
- **Corrida/ranking:** a posição vem de um ranking interpolado, de modo que a ultrapassagem desliza em vez de pular. No momento da virada, desacelerar e nomear ("2009: Samsung passa a Nokia"), depois soltar.
- **Revelar um por vez:** uma série, depois a próxima. O olho só acompanha uma coisa se movendo.
- **O gráfico preenche o quadro.** ~80 % da largura e 60–70 % da altura; rótulos pequenos ao lado. Sem número de passo, etiqueta de canto, barra de progresso nem frase explicando cada batida: o player já mostra progresso.
- **Fundo e cor vêm do assunto**, não de azul-marinho com neon e brilho (ver "cara de IA" em `revisao.md`).

Orçamento de tempo:

| Momento | Duração |
|---|---|
| Primeiro quadro / abertura | segurar 1–1,5 s para ler eixos e unidade |
| Cada linha de dado (corrida) | 0,3–0,6 s |
| Momento destacado (virada, recorde) | +0,5–1 s de desaceleração |
| Contador | 1,0–2,0 s, assentando 6–10 f antes da frase de apoio |
| Estado final | segurar 2–3 s (a conclusão tem que pousar e dar para dar print) |

### Conferir antes de exportar

Número errado não é perdoável, desalinhamento de 1 px é. Renderizar stills em cada batida (mínimo 8 no filme), montar com `scripts/contact-sheet.sh` e olhar a folha inteira: algum quadro funcionaria como slide parado? A maior parte do quadro está vazia? Os dígitos estão exatos (sem `1287.4013`)? A coluna certa foi ligada ao dado? Conferir **com o dado real da peça**, não com o de exemplo.

## C. Infográfico sequenciado (ícones, números, conectores)

- **Desenhar o quadro parado primeiro**; a animação só decide *quando* cada coisa já posicionada aparece, nunca o layout.
- **Escopo:** uma ideia central, 3–5 dados de apoio. Mais de cinco elementos disputando e a cascata vira caos.
- **A ordem de revelação é a hierarquia:** título → ícone (âncora do item) → número (contador) → rótulo → conector.
- Ícone ganha a entrada mais forte (pop com overshoot pequeno, só se o tom permitir, ver `direcao.md`). Conector se desenha *entre* os dois itens que liga, pousando quando o destino termina.
- Nunca dois números contando ao mesmo tempo. Cada item respira ~0,5 s antes do próximo.
- Termina com o infográfico **completo e parado** por 2–3 s: a conclusão é o quadro montado.

| Momento | Duração |
|---|---|
| Título (deixar pousar) | 0,8–1,2 s |
| Por item (ícone → contador → rótulo) | 1,2–2,0 s |
| Conector se desenhando | 0,4–0,6 s, sobrepondo o próximo item |
| Hold final | 2–3 s |
