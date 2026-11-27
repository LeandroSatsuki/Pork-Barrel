# Forja: arte do passeio do dono r36 (D079–D081)

## Como foi feito
- Tudo na Forge, sem Meshy (nenhum crédito gasto; o `custo.md` não muda).
- Não toquei em `game/scripts` nem nos JSON.
- **Estado:** pronto para o programador. Nada aqui está aceito; quem aceita é o dono.
- Para refazer, na raiz da Forge:
  - `bash projects/frame-and-deny-jam/constroi_forja_r36.sh [--sem-modelo] [fr_id ...]`
  - casca da oficina: `constroi_forja_fora.sh`
  - céu: `py -3.12 projects/frame-and-deny-jam/scripts/ceu_tarde_r36.py <saída>`
- Código: `scripts/forja_r36_geo.py`, `forja_r36_pinta.py`, `forja_r36_gen.py`, `ceu_tarde_r36.py` e `forja_fora_pinta.py` (repintura).
- O GLB anterior de cada peça sobrescrita fica em `.cache/forja_r36/antes_*`.

## Lineups (nesta pasta)
Luz `tarde` e céu novo. As cenas foram montadas nas coordenadas do jogo com `lineup.gd --lab-cena`; a `cena_fazenda.json` está nesta pasta.

| Arquivo | O que mostra |
|---|---|
| `lineup_parede_quintal.png` | A oficina vista do quintal, do ponto de `dono_01` |
| `lineup_fazenda_oeste.png`, `lineup_fazenda_leste.png`, `lineup_fazenda_sul_vila.png` | Trigal, trigal ao longe, colinas, vila (casas repintadas, casa alta) e árvores novas |
| `lineup_carrinho_isolamento.png` | Carrinho antes e depois, tábuas pregadas e cavalete |
| `lineup_lampiao.png` | Lampião antes e depois |
| `lineup_ceu.png` | O PNG do céu: antes (em cima) e depois |

## Onde cada peça vai

### 1. Parede de fora (dono_01: "escura e lisa")
Mesmos arquivos, só a textura mudou: `oficina_fora/parede_fora_2x3.glb`, `parede_fora_porta_2x3.glb`, `parede_fora_janela_2x3.glb`, `telhado_oficina.glb` e `telhado_deposito.glb`. Nada muda no jogo.
- **Reboco:** caiado claro no tom 3, com salpico miúdo de pixel.
- **Remendos:** onde o reboco caiu aparece a pedra com junta, e uma trinca fina aqui e ali.
- **Fuligem:** só numa franja pontilhada sob o beiral (as manchas grandes chapadas saíram).
- **Enxaimel:** madeira escura com valor (veio no comprimento, aresta clara), em vez de preto.
- **Embasamento:** blocos em 2 tons com a junta escura e a aresta de cima clara.

### 2. Fazenda (D079: "trigo até o horizonte e colinas")
São 3 camadas. A vila (muro e casas ao sul, z 23–45) não muda de lugar. A montagem testada está em `cena_fazenda.json`.

| Camada | Peça | Medida e pivô | Onde (mundo do quintal) |
|---|---|---|---|
| Trigal perto | `fundo/trigal_4m.glb` | Módulo 4 × 4 m, topo do trigo a ~0,8 m, 12 leiras; pivô no canto de baixo (cresce para +X e +Z), como os tiles do chão. A borda tem os talos pintados | Grade de 4 m: oeste x −36..−8 × z −24..20 (8 × 12), leste x 8..36 × z −24..12 (8 × 10), norte, atrás da oficina, x −8..8 × z −36..−8 (4 × 8). Cerca de 210 módulos: use `MultiMeshInstance3D` (1 draw call) |
| Trigal ao longe | `fundo/trigal_longe_40m.glb` | Cartão 40 × 6 m que sobe 1,8 m para longe; pivô no centro da borda da frente; o campo cresce para +Z local | Anel a ~50–60 m: (−58; 0; −4) giro −90; (58; 0; −6) giro 90; (−20; 0; −56) e (20; 0; −56) giro 180; (−50; 0; −40) giro −135; (50; 0; −40) giro 135 |
| Colinas | `fundo/colinas_90m.glb` | 5 domos baixos (~90 × 4 m de altura, exportado em escala 0,25), roças em gomos com sebes; pivô no centro da base | (−110; −0,5; −20) giro −90; (110; −0,5; −30) giro 90; (0; −0,5; −110) giro 180; (−80; −0,5; −90) giro −140; (80; −0,5; −90) giro 140. O morro com o moinho (z 109) fica |

- **Chão entre o quintal e o trigal:** o `campo_120m` atual serve.
- **O "quadro falso" que boia no mar** (`dono_02`) é o `fundo/janela_vista.glb`. O cartão de 4 × 3 m foi feito para ficar atrás da janela da oficina e aparece por fora. Remover é com o programador (D079); a arte não muda.

### 3. Vila e árvores menos cartoon
Os mesmos arquivos foram sobrescritos (mesmo pivô e mesmo tamanho), então nada muda no JSON: `fundo/casa_palha.glb`, `casa_sobrado.glb`, `casa_puxado.glb`, `arvore_redonda.glb` e `arvore_dupla.glb`.
- **Casas:**
  - reboco gasto: onde ele caiu aparece a pedra com junta;
  - escorridos verticais;
  - sombra do beiral: faixa de 0,5 m sob o telhado, 2 tons;
  - paleta 8% menos saturada que a do lote 5.
- **Árvores:** copa em 8 massas de folha separadas (antes era uma bola facetada), galhos à mostra e folha em pixel (cada texel claro, médio ou escuro conforme a luz, mais salpico). Nada de mancha camuflada.
- **Casa nova `fundo/casa_alta.glb`** (4 × 4 m, 3 andares, 9,8 m até a cumeeira), para variar a altura. Na cena de teste ficou em (−24; 0; 36) giro 160 e (13; 0; 44) giro 200.
- **Mais variação de altura:** escala Y de 0,9–1,15 nas casas que repetem, no JSON do programador.

### 4. Céu (dono_02: lilás com faixas serrilhadas)
- **Arquivo:** `fundo/ceu_fim_de_tarde.png`, sobrescrito com o mesmo nome. Agora tem 1024 × 512; antes tinha 512 × 256. O JSON (`"ceu"` em `forja.json`) não muda.
- **Gradiente:** de azul-ardósia no alto até o pêssego no horizonte, numa rampa de 12 cores com dither ordenado entre vizinhas. O dither é feito em 512 × 256 e ampliado 2× (pixel grande, mas sem os degraus de 3° que o pixel de 4× fazia no céu).
- **Nuvens:** 4 nuvens baixas, alongadas, com a barriga quente.
- **Abaixo do horizonte:** a névoa.
- **Nenhuma faixa listrada.**
- **O anterior** está em `.cache/forja_r36/antes_ceu_fim_de_tarde.png`.

### 5. Lanterna (dono_03)
`deposito/lampiao.glb` foi sobrescrito. Mesmo pivô, mesmo nó `luz` (0; 0,17; 0,20) e mesmo tamanho (0,18 × 0,44 × 0,3 m).
- **Peça:** chapa com voluta, alça, base e chapéu de latão torneados, 4 montantes, respiro.
- **Vidro:** âmbar médio, não branco.
- **Chama:** pequena por dentro, na malha `chama` (para emissivo).

**O círculo duro na parede não é da textura: é a luz.** O `OmniLight3D` do prop (`forja.json`: energia 1,6, alcance 5) fica a 0,2 m da parede. A 20 cm a intensidade satura no tonemap e faz um disco chapado. Sugestão ao programador (não mexi):
- energia 0,8–1,0;
- `omni_attenuation` ~0,6 (queda mais suave perto);
- `light_specular` 0,2;
- e, se puder, a luz 0,1 m mais para fora (z 0,30).
- O halo na parede fica com a própria luz; não pus cartão de brilho, porque cartão com alpha faz o mesmo círculo.

### 6. Carrinho (D081) e isolamento de porta

| Peça | Medida e pivô | Onde |
|---|---|---|
| `guardar/carroca.glb` (sobrescrito) | Mesma caixa e pivô (leito 1,56 × 1,0 m, tampa a 0,92 m, rodas em x ±0,86): a colisão de `sala.gd`:746–750 não muda | Onde já está (fora da porta no P/M, no quintal no G); como barreira, na frente da porta, com a tampa do brasão virada para quem chega |
| `isolamento/tabuas_porta_1m.glb` (Forja) | Vão de 1,0 × 2,2 m tapado com 2 sarrafos, 3 tábuas tortas e 1 diagonal, pregos; pivô no centro da base do vão, frente +Z | Porta oficina ↔ depósito (P, onde o depósito fecha): (3,04; 0; 2,01), giro −90 (a frente para a oficina). Serve em qualquer vão do kit: centro do vão em x local 1,01 da peça `parede_porta_2x3` |
| `isolamento/cavalete_forja.glb` (Forja) | Cavalete de serrador de 1,3 × 0,81 m com tábua atravessada e saco de areia; pivô no centro da base, ao longo de X | Na frente das tábuas, a 0,6 m (2,4; 0; 2,0), giro 90; ou sozinho no portão do quintal (2; 0; 8,9) quando o quintal fecha |
| `mansao/isolamento_reforma.glb` (Mansão, D081) | Cavalete de obra em A de 1,4 × 1,0 m, tábuas listradas verde e marfim, a fita "EM REFORMA" em vinho, lata de tinta e pano; pivô no centro da base, frente +Z | Nos vãos que fecham na Mansão: porta da cozinha (−4,0; 0; −1,1), giro 90, e o vão da galeria no alto da escadaria. A tabela fica no relatório da Mansão |

**Carrinho, de perto:**
- 8 tábuas no leito, laterais e tampas de tábuas com frestas;
- cintas e estacas de ferro com rebites;
- o brasão (P e B) na tampa de trás;
- rodas de 8 raios com aro e cubo;
- varais com punhos de couro e o pé de apoio.
- **Carga:** lona enrolada contra a frente, rolo de corda num canto e a pá amarrada por fora. O leito fica livre para os artefatos.

**Peças de isolamento que assumo:** as 3 da tabela (tábuas pregadas e cavalete da Forja; cavalete "em reforma" da Mansão). Para os outros cenários, se o programador listar as portas, faço no mesmo molde: Moinho (sacos empilhados e tábua) e Porto (corrente com cadeado e caixote).

## O que conferi e o que não conferi
- **Conferi:**
  - Os lineups com luz `tarde` e o céu novo, nas posições do jogo.
  - Toda peça passou na validação da Forge.
  - O primeiro brasão do carrinho saía com o B coberto pela cinta (lia "P E"). Mudei as cintas de tras para x ±0,62.
- **Não conferido:**
  - No jogo de verdade.
  - O custo de desenho dos ~210 módulos de trigo, que depende do MultiMesh do programador.

## Adendo r38 (auditoria do crítico, nota 82)
**Trigal (`fundo/trigal_4m.glb`):** mesmo nome, pivô e pegada de 4 × 4 m. A cena não muda.
- Antes era uma laje com borda escura e reta.
- Agora tem um leito baixo de terra (0,25 m) e 10 leiras. Cada leira tem 2 trechos de altura irregular (0,7 a 0,95 m), com crista ondulada.
- Na borda −Z ficam 9 espigas soltas e inclinadas, então não sobra aresta reta.
- A base é pintada em tons de terra perto do chão e o trigo só clareia acima de 0,75 m.

**Céu (`fundo/ceu_fim_de_tarde.png`):** mesmo arquivo.
- A faixa de nuvens agora fica só baixa, perto do horizonte, e com cores mais claras.
- O zênite é liso, sem a mancha que lia como buraco.

**Lineups (luz `tarde`):**
- `lineup_r38_trigal.png`
- `lineup_r38_ceu_cima.png`

**A ver:** de muito perto as leiras ainda lembram tábuas. De longe, na distância do jogo, leem como fileiras. Não conferi dentro do jogo.
