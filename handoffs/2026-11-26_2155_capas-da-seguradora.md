# Handoff · Estudo do menu de Pork Barrel

26/11/2026 · Codex · Greybox em andamento, estudo paralelo de UI.

## No disco

UI04 está em **proposta**. O comparador abre as capas O Barão e O guichê. Iniciar turno percorre uma amostra de diálogo da Forja em três quadros e volta ao título. EN/PT, controle de volume e foley de papel e carimbo funcionam no navegador. O dono ainda vai escolher a direção. O build r38 segue o handoff de cenário anterior.

- Fonte do estudo e briefing para arte e roteiro em `ui-proto/capas-da-seguradora/`.
- Duas capturas de capa, página de diálogo e comparação em `evidencias/capas-da-seguradora/`.
- Card próprio Pork Barrel no Mr. Mak, etapa “Comparar as capas da seguradora”. A etapa HTML contém as imagens, a fonte, o CSS e o JS embutidos. Atualizar a cópia quando a proposta mudar.
- Registro UI04 em `PROJETO.md` e identificadores de geração em `custo.md`.

## Verificação

Abrir `ui-proto/capas-da-seguradora/index.html`. Escolher a segunda capa, trocar para PT, ouvir o carimbo em Som e percorrer a cena com Enter. Esc fecha os diálogos. QA independente executou as duas alternativas em Chrome, em larguras entre 320 e 1920 px. Conferiu volume 0 e 75%, troca de idioma e retorno do foco.

O enquadramento inicial de A escondia o olhar e a moeda no desktop. A correção preservou a ilustração inteira numa sangria vermelha. Em 320 px a tarja ainda cobria a moeda. Agora a tarja sai em telas estreitas. A cópia final do card foi aberta diretamente em Chrome a 320 px, com a imagem carregada, tarja ausente e avanço completo até o terceiro quadro, sem erro de página ou requisição.

## Para continuar

Registrar as palavras do dono sobre a capa, a virada de quadro e o som. A escolha entre o guichê e a audiência do Barão é independente do nome e da espécie final do perito. Ainda falta o julgamento humano de gosto e de áudio. Nenhuma cena foi integrada ao Godot nesta rodada.

Skills de continuidade: `game-ui`, `narrativa-humor-acido`, `game-art-director` e `critico-de-arte`. Os testes encerraram os navegadores que abriram.
