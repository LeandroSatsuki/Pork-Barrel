# Custo: Pork Barrel

Regras em `processes/registro-de-custo.md`. Nunca grave chaves, tokens ou links assinados aqui.

## Gerações pagas
| Data | Provedor | Modelo | Pedido | ID do job | Custo (US$ ou créditos) | Resultado | Arquivo |
|---|---|---|---|---|---|---|---|
| 2026-11-24 | Meshy (créditos da promoção) | Nano Banana Pro (imagem) | referência do telescópio da Torre, 2 imagens (prova da rota D040) | (painel do Meshy, 24/11 17:05) | 18 créditos | 2 imagens; escolhida a 2ª (mais facetada) | conceito/rodadas/torre/meshy/ |
| 2026-11-24 | Meshy (créditos da promoção) | Meshy T2.5 (Topologia inteligente, 2000 polígonos, sem textura) | telescópio da Torre, imagem para 3D | (painel do Meshy, 24/11 17:08) | 25 créditos (tabela do painel) | 1.990 faces, 1 malha sem UV; baixado e guardado (sha256 8d9384b0…) | game/assets/modelos/torre/meshy/fonte/telescopio_meshy.glb |
| 2026-11-24 | Meshy (créditos da promoção) | Nano Banana Pro (imagem) + Meshy T2.5 (Topologia inteligente, sem textura) | lote Meshy da Torre, 10 peças (planta_a..e, alambique, caldeirao, erva_daninha, muda_fora, folhas_abertas): 1 imagem (9) + 1 imagem para 3D (25) cada | (painel do Meshy, 24/11 18:00–18:16) | **190 créditos** (saldo 1.341 → 1.151): 10 imagens + 5 em Topologia inteligente a 1.200 polígonos (5 cada; plantas a–d e muda) + 5 em Alto Detalhe (25 cada; a configuração voltou ao padrão ao recarregar: alambique, caldeirão, erva, folha, planta_e) | 10 GLB baixados. Alto Detalhe vem com 100–300 mil faces e precisa de redução. A folha virou um arco vazio (provavelmente inútil) | game/assets/modelos/torre/meshy/fonte/*_meshy.glb |

Saldo do Meshy: 1.264 no início → 1.246 depois das imagens → 1.341 às 17:10 (o saldo subiu; entrou crédito de promoção no meio). Confira no painel antes de cada lote.

## Sessões de agente

Em 26/11, o ImageGen integrado gerou as duas ilustrações de capa e a tira de diálogo do estudo UI04. O retorno identificou os arquivos por `exec-b639b27c-477e-4be9-8380-28bfd481d6ee` (Barão), `exec-e78ea908-0c48-4ad3-a1ad-a3b41bf77921` (guichê) e `exec-b18c1140-7e06-4115-b6ac-4d425b695604` (tira). Valor e créditos não foram informados. Os três resultados estão em `ui-proto/capas-da-seguradora/arte/`.

| Data | Modelo | Esforço | Fase | Duração | Uso do plano / tokens | Observação |
|---|---|---|---|---|---|---|

## Horas humanas
| Data | Atividade | Horas |
|---|---|---|

## Totais e custo unitário
| Item | Total | Unidades | Custo por unidade |
|---|---|---|---|
| Personagens | | | |
| Níveis | | | |
| Efeitos (VFX) | | | |
| Sons | | | |

## UI06 — identificação dos retornos de imagem

Em 26/11 o ImageGen integrado devolveu quatro imagens. O provedor não informou preço ou consumo de créditos. A matriz do brasão e a da moeda foram desenhadas no projeto.
- `exec-5b3a7c80-ebfa-47fd-ab27-71a434d28123` · primeira tira de objetos de escritório, descartada por D092.
- `exec-552a3100-22d9-4164-b8f7-29402eb6ac68` · folha de elenco, rejeitada por D092.
- `exec-0bb9ce4e-f98a-463f-a628-70b43f63bc96` · página da parede, quatro quadros, em `conceito/identidade-agencia/a-parede.webp`.
- `exec-f616f38b-2c0a-4953-9d16-bd6400cb5b7d` · estudo dos departamentos em `conceito/identidade-agencia/banco-de-horas.webp`.

UI07, 26/11. ImageGen integrado, derivação do Barão a partir da gravura aprovada e do mapa de cor da parede do kit. Identificador de retorno `exec-b9555c0f-c8d4-402b-8367-a72e34882f0b`. Valor e créditos não informados. Resultado tratado em `ui-proto/menu-principal-r2/arte/barao-pixel.png`. Fundo capturado localmente no Godot.
UI08, 27/11. ImageGen integrado. Uma estampa da apólice de dragão sob o carimbo. Job exec-09868ad6-4aeb-4281-ad2b-11ce11373f4c, gerado e usado em ui-proto/menu-expediente/arte/carimbo.png. Valor e créditos não informados pelo provedor.
UI09, 27/11. Uma edição no ImageGen integrado da gravura autorizada em UI08. Job exec-4be3e9fa-7f48-45bc-90a8-a3c009fb62ca. Carimbo com monograma PB no papel e na peça, em ui-proto/referencias-de-menu/carimbo-pb.png. Valor e créditos não informados.
UI09, correção do dono. A tiragem com folha (exec-4be3e9fa-7f48-45bc-90a8-a3c009fb62ca) foi substituída. Nova edição no ImageGen integrado, exec-33f90fa8-7c44-4884-9fdb-738047b48381, referenciada pela matriz vetorial de porco PB; usada em carimbo-porco-pb.png. Valor e créditos não informados.
UI10, 27/11. ImageGen integrado, edição da ilustração original do carimbo na pose levantada com referência adicional da nova matriz frontal PB. Job exec-927ef054-b2eb-4645-8119-a426e4776871, usado em ui-proto/menu-setores/arte/carimbo.webp. Valor e créditos não informados.

UI11, 27/11. Três gerações do ImageGen integrado, com valor e créditos não informados pelo provedor.

- exec-980d1039-345d-4ce7-aeca-0ca71aaf09e5 · capa com cabo vertical e base voltada para a folha.
- exec-d873418e-0ea5-4827-9250-a5d516d9dbd8 · edição com papel visível entre base e sombra, final em ui-proto/agencia-pixel/arte/capa.webp.
- exec-0d03c12f-1a4c-43a0-9d0c-6a85c6c6caa7 · papel ornamentado, convertido para ui-proto/agencia-pixel/arte/papiro.png. As dez fotos das fases vieram do Godot local.

UI12 · 27/11. ImageGen integrado. O provedor não informou o valor monetário nem os créditos.

- exec-0b4e4df7-26b1-4e18-91a9-2f06a48f9eb8 · sala de sinistros com balcão e tubo pneumático.
- exec-02620b11-0c04-434d-bc3a-a8ee2247104a · quatro salas, recortadas em Pessoal, Suprimentos, Metas e Acervo.
- exec-0d039445-af01-4b98-9509-6be0a69076fc · cinco gravuras de equipamento e cartola do acervo.
- exec-3e775b44-82b8-4c3d-b31f-27eb70a652a3 · papel de instrumento formal, com borda impressa.
- exec-eae676f4-882e-408c-b447-2203150e2a67 · prancha de cinco retratos de plantão.
- exec-dec4d52e-2c7a-4e8d-b4ed-0bf534e7b700 · intervenção na pintura da capa, chapa limpa.
- exec-9161a26b-f7be-4f00-928d-a29616811cba · três objetos transparentes para o título.
- exec-0e149893-d8d6-47f9-9dca-c74d6a9e7e51 · pasta de couro da correspondência.
- exec-b9917509-fa3e-49de-917c-2858093b8f76 · edição final da capa; placa mais profunda e suspensão visível para a nova impressão PB.

### 27/11/2026 · UI13 · Via do perito

ImageGen integrado ao Codex. A ferramenta devolveu os IDs e os arquivos. Preço por job em aberto.

| Job | Imagem | Resultado |
|---|---|---|
| exec-d26d5c9a-59c4-46e4-b85c-bb34bcdaafc3 | Primeiro estudo da pausa com carteira | Arquivado após correção da referência, docs/ui_prototype/caderno-de-campo/arquivo-primeiro-estudo.png |
| exec-00a0e70a-082a-4963-8338-3d9490addef6 | Laudo após execução de menu_3d_cena1.html | Proposta, docs/ui_prototype/caderno-de-campo/laudo-conceito.png |
| exec-7d74f1a0-6f48-4582-8e74-787a7f4e98f9 | Campo e pausa com a pasta de Arthur | Proposta, docs/ui_prototype/caderno-de-campo/campo-e-pausa.png |

### 27/11/2026 · UI14 · Brasões da seguradora

ImageGen integrado ao Codex. Valor individual não informado pela ferramenta.

| Job | Pedido | Resultado |
|---|---|---|
| exec-f8630307-5fd1-4b99-be97-3d040f229237 | Prancha com quatro direções de brasão | O dono escolheu desenvolver o Monóculo do Barão. docs/ui_prototype/brasoes-da-firma/quatro-brasoes.png |
| exec-bc023e85-7ece-40b5-b729-1f5b43fc2e8e | Quatro variantes do Monóculo, duas com PB | Proposta. docs/ui_prototype/brasoes-da-firma/variantes-monoculo.png |

### 27/11/2026 · UI15 · Brasão PB

ImageGen integrado · exec-c13d1fe5-9a2a-4e83-8241-fecba149d4eb · síntese do Monóculo do Barão em uma tinta com PB na base · proposta em docs/ui_prototype/brasoes-da-firma/barao-pb.png. Preço individual em aberto.
