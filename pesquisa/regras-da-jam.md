# Regras da OpenGame Game Jam #1 que mudam o nosso trabalho

Fonte: https://opengame.io/jam, lida em 2026-11-22. A página /rules deu 404; se voltar, reler.

## Prazos
- As inscrições fecham em **18/12/2026, 23:59 PT** (19/12, 04:59 BRT). Vale a última versão publicada até o prazo. Dá para reenviar quantas vezes quiser antes disso.
- Prêmios em 30/12.

## O que desclassifica (checklist de entrega)
- [ ] Jogo criado durante a jam. Nada de sistemas, níveis ou jogabilidade de um jogo anterior. Os juízes podem pedir o histórico (git), por isso nunca se copia nada de `reserva/`.
- [ ] Individual. Os ajudantes são creditados na página.
- [ ] Navegador desktop, **mouse + teclado** (controle é opcional), nada a instalar, sem conta, sem login e sem e-mail.
- [ ] **Responde ao redimensionar a janela.**
- [ ] O primeiro quadro é desenhado sem servidor (a revisão é offline). O `index.html` fica na raiz e sem compressão.
- [ ] Godot: export single-thread, PWA desligado, Extensions Support desligado, **`.pck` sem criptografia**.
- [ ] Sem pagamentos, anúncios, cripto ou chave de API no build.
- [ ] Licença de tudo (arte, áudio, fontes, código), com crédito como cada licença pede. Assets de IA são permitidos se os termos da ferramenta deixam usar.
- [ ] "Jogos completos e jogáveis, não protótipos inacabados." O protótipo é uma etapa; a entrega precisa estar completa.

## Como pontua (5 critérios, pesos iguais, 29 juízes)
1. **Criatividade e originalidade**
2. **Profundidade:** "mais a achar quanto mais se joga" (árvore, sinistros, locais, sinergias)
3. **Diversão:** "o primeiro minuto faz querer um segundo" (é o nosso portão do protótipo)
4. **Performance:** carrega rápido, roda liso num notebook comum. O tempo até o primeiro quadro jogável conta.
5. **Fidelidade visual:** arte, animação, luz e efeitos

Não valem pontos: jogadas, curtidas, placar do SDK, multiplayer e posts.

## Trilhas e prêmios
- **Best Game Overall:** todos concorrem.
- **Uma trilha de gênero** por jogo. Para nós: Simulation & management (recomendado) ou Puzzle & casual.
- **Trilhas de patrocinador**, que somam com o prêmio em dinheiro:
  - **ElevenLabs:** voz, som ou trilha. Já temos o conector, e quem entra ganha 1 mês do plano Creator.
  - **Meshy:** modelos 3D.
  - **fal.**
- Inscrição cruzada no **Chroma Awards** até 7/1/2027.

## Envio
CLI `opengame` (no Windows, falha com `filesystem_unsupported`: usar WSL ou a API), ou as skills `opengame-deploy` e `opengame-jam`. A revisão automática escreve a descrição; nós conferimos, escolhemos a trilha e confirmamos.
