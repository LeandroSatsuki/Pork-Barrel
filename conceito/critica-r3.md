# Crítica r3: as 5 ações (crítico isolado, 22/11)

Objeto: `conceito-r3-acoes.md`. Régua: Keep "controles responsivos... já sei o que fazer", Avoid "fácil demais", D018 "umas 2 mecânicas a mais", FEEL.md e a crítica r1. **Ainda não jogado por uma pessoa.** As skills `coerencia-de-mecanicas` e `game-design-critic` não têm regras do dono ainda (aprendizado vazio).

## Resumo
A direção resolve a falta de tensão: as ações passam a custar atenção, e não só tempo. Mas a proposta conta 5 mecânicas, e o dono pediu ~2. A leitura certa é: **2 novas (guardar, queimar) e 2 evoluções do que já existe (martelo vira anel, artefato vira segurar)**. O borrar do esfregar sai. O maior risco é a **punição em cadeia**: hoje, 3 dos 5 erros criam uma prova que pede *outra* mecânica.

## Vereditos
| Ação | Veredito | Por quê |
|---|---|---|
| Esfregar + borrar | **CORTA** (ADIA como condição "chão encerado") | Mexe no verbo que o dono elogiou. O FEEL diz "cada px movido limpa"; punir o mouse rápido inverte isso, e o limite de "rápido demais" é invisível (falha no teste do ensino). O esfregar já tem tensão: gota e brasa |
| Consertar com anel | **FUNDE** com o martelo atual | O anel é só o desenho da janela de 0,35 s que já existe, então não conta como mecânica nova. O erro **não** cria rachadura; ele entorta o prego e custa tempo |
| Guardar com contornos | **ENTRA** (nova nº 1) | Passa no 2+: usa o espaço (estante e painel), a memória e as mãos ocupadas. Tem uma contradição a corrigir: "só encaixa no contorno certo" e "colocar no lugar errado é prova" não valem juntos. Fique com o encaixe: o erro é impossível, e a tensão é achar e carregar |
| Queimar com fole | **ENTRA SE** (nova nº 2) | A condição: largar no meio **pausa** a barra, e a prova segue no fogo esfriando, sem virar fuligem. Prender o jogador na fornalha é a escolha tensa certa. A fumaça é punição dupla |
| Levar segurando | **ENTRA SE** (evolução) | A condição: **a câmera não oscila**. O FEEL diz "a câmera é o mouse", e mira oscilando quebra o Keep. Quem balança é o objeto. Segurar só vale para o artefato; os restos seguem com o clique alternado do CR-02, que corrigiu o F3 |

Contagem final: 2 mecânicas novas, 2 evoluções e 1 corte. Fica dentro do D018.

## Punição em cadeia (o risco principal)
Como está, cada erro leva a outro: borrar dá mais área para esfregar; a rachadura dá +1 dano e mais anéis; a meia queimada dá fuligem para esfregar. Num contrato P de 100 s, dois erros seguidos fazem o jogador sentir que o jogo pune a pressa que o próprio relógio pede. **Regra proposta: o erro custa tempo ou valor, nunca uma prova de outro tipo.** A exceção, que é legível e engraçada, é o artefato que cai: vira cacos (resto → fornalha) e perde 50% do valor.

## "Pressa cria prova" é legível?
Só se 3 coisas acontecerem:
1. o erro tem som e efeito **no mesmo quadro**;
2. a consequência aparece **onde** o erro aconteceu;
3. o laudo diz a causa ("vaso: caiu no caminho").

O anel, o fole e o artefato passam. O borrar falha, porque o jogador não vê o limite. O guardar, com encaixe, não tem erro e não precisa de regra.

## Números iniciais (a calibrar com a sonda)
| Ação | Valor |
|---|---|
| Anel | 3 pregos (P) a 5 (G); o anel fecha em 0,8 s; perfeito ±0,06 s, bom ±0,15 s; fora disso o prego entorta e pede +1 clique (~0,5 s). O jogador anda livre entre os pregos, sem trava de câmera |
| Guardar | 3 objetos no P, 6 no G (roubo: 8). O contorno brilha a ≤ 8 m quando o jogador segura o objeto; encaixe magnético a 0,5 m. Meta: 3–5 s por objeto |
| Queimar | 8 bombadas em ritmo livre (≈2,5 s); a barra perde 10%/s fora do fole; 1 prova incriminadora por contrato no P, 2 no G |
| Artefato | 2,7 m/s (60%); o botão segurado, se solto, o põe no chão sem quebrar; bater a > 3,5 m/s quebra; correr é permitido (o risco é a escolha) |

Conta de tempo do P com o robô: ~7 s de esfregar + 3 de restos + 3 de anel + 12 de guardar + 6 de queimar + 8 de artefato + ~30 de deslocamento ≈ **70 s**. Uma pessoa 2× mais lenta precisa de ~140 s, contra os 100 do CR-02. **Agora há o que priorizar sem cortar mais tempo.** Confirme rodando o `critico_limpa_tudo`.

## Acontecimentos: diferentes o bastante?
- **Roubo**: sim. É quase todo guardar, e é o único teste real da nova mecânica.
- **Dragão**: sim, com um ajuste. Hoje são 4–6 escamas como restos; se todas pedirem fole, o contrato vira bombear. Faça **1 escama grande** para queimar e deixe o resto como restos.
- **Slime × dragão**: ficam próximos (esfregar, consertar e guardar nos dois). O que os separa é a prova que cresce (gota × brasa). Mantenha essa diferença.
- **Roubo sem prova que cresce**: perde a pressão própria. Sugestão: **pegadas de bota que levam ao barril**; enquanto o "tesouro" está lá dentro, o laudo conta tudo em dobro. Isso puxa o artefato cedo.

O ícone das ações no contrato é a melhor ideia de legibilidade da proposta: o jogador planeja antes de entrar.

## Escala: elo que se mata
"Fole automático", "etiquetas mostram o lugar" e "luva firme" **apagam** a mecânica que acabaram de criar. Dê validade a cada um:
- fole: metade das bombadas;
- etiquetas: só por 5 s ao entrar;
- luva: perdoa 1 batida por contrato.

## Forte, não mexer
- Uma regra fixa por ação, aprendida uma vez.
- A fornalha servindo a jogar fora e a queimar (uma peça, dois custos).
- O mapeamento das ações feito com as palavras do dono.
- Gigante e assassinato ficam para depois.

## Perguntas ao dono
1. Erro custa tempo e não cria prova de outro tipo? (recomendado: sim)
2. O esfregar fica como está? (recomendado: sim; o borrar só como condição depois)
3. Na pressa, o artefato cai quando o jogador solta o botão ou só quando bate? (recomendado: só quando bate)
