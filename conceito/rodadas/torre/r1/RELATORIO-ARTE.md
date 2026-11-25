# Arte da Torre r1: o que o programador precisa (24/11)
São 50 GLB, todos com PASS. Lote 1 em `game/assets/modelos/torre/`, jardim em `torre/jardim/`, Meshy em `torre/meshy/`. `escorregador.glb` e `escada_galeria.glb` foram apagados: a calha substitui o escorregador.

## Medidas (m, L×A×P; base em y=0, salvo quando indicado)
**Lote 1:**
- Paredes: parede_curva, _janela e _porta 1,07×4,00×2,45 (30°, raio interno 4,5).
- Piso e poço: piso_setor 4,03×0,20×2,45 (topo em 0); poco 2,66×1,50×2,66 (garganta desce até −0,60).
- Circulação: escada_espiral 1,17×1,00×1,70 (sobe 1 m a cada 22,5°); galeria 1,47×1,78×2,25 (deck a 2,4, apoios a partir de 1,62); escadinha_atalho 0,62×1,72×1,17 (sobe 1,6 m); calha_modulo 2,70×2,36×2,64 e calha_boca 2,75×3,21×2,68 (descem 2 m em 90°, raio 2,2; os apoios vão a −0,21).
- Estantes: estante_curva e estante_selo 0,96×2,20×2,25; estante_alta 0,96×3,90×2,25; estante_frascos 1,20×1,80×0,35; prateleira_frascos 1,21×0,90×0,25.
- Laboratório: atanor 1,02×2,31×1,02; bancada 1,60×1,05×0,70; caldeirao 0,86×0,67×0,82; alambique 0,90×0,67×0,48.
- Provas: livro_fora_a, _b e livro_selo 0,23×0,06×0,16; livro_fora_c 0,45×0,04×0,17; frasco_quebrado 0,33×0,06×0,33; pocao_derramada 1,00×0,80 (decal); degrau_rachado e degrau_ok 0,90×0,26×0,32; pergaminho_chamuscado 0,57×0,09×0,30.

**Jardim:**
- Chão e bordas: terraco_setor 4,06×1,60×2,46 (piso em 0, parapeito 0,9, merlão até 1,4); canteiro 3,60×0,25×3,60 (90°).
- Sebes e folhas: sebe_aberta e sebe_fechada 1,93×1,15×0,50; folhas_fechadas 3,40×0,18×3,50; folhas_abertas 3,29×1,11×3,56.
- Relógio: relogio_flores 3,20×0,10×3,20 (anel de raio 1,0 a 1,6); relogio_ponteiro 1,70×0,06×0,20.
- Latão: sino_vento 0,23×0,51×0,21 (pendura do topo); telescópio (use `meshy/telescopio.glb`, 2,55×2,48×1,08).
- Plantas: planta_a a planta_e, entre 0,4 e 1,2 m.
- Provas e bancada: muda_fora 0,29; bancada_plantio 1,40×1,18×0,60; erva_daninha 0,75×0,59×0,72; vaso_ok e _quebrado; trelica_ok e _quebrada 1,01×1,60.

## Nós (posição local em m)
- atanor: boca (0, 0,475, 0,475). poco: boca (0, 0,90, 0).
- escada_espiral: base (4,0, 0, 0), topo (3,70, 1,0, 1,53); o topo de um módulo é a base do próximo.
- escadinha_atalho: base (0,0,0), topo (0, 1,60, −1,03).
- calha_modulo: entrada (2,2, 2,0, 0), saida (0, 0, 2,2). calha_boca: os mesmos, mais o grupo trava (trava_barra e trava_selo).
- estante_curva: lugar_livro_0..4. estante_alta: lugar_livro_0..8. estante_selo: lugar_livro_0..4 e giro (4,5, 0, 0), na dobradiça.
- estante_frascos: lugar_frasco_0..4 (5). degrau_*: prego_0..1. vaso_*: prego_0..1. trelica_*: prego_0..2.
- bancada_plantio: lugar_muda_0..2 (y 0,96). sebe_fechada: portao (anime a escala de portao_sebe). sino_vento: som (0, −0,275, 0).

## Atenção
- À noite, livro_fora_a, livro_fora_b, livro_selo e o torrão da muda ficam fracos. A proposta é um brilho de interação no jogo em vez de clarear a paleta.
- As peças que vão para o Meshy (plantas, alambique, caldeirão, erva, muda, folhas_abertas) mantêm o mesmo nome do arquivo. Por enquanto, use a versão da Forge.
