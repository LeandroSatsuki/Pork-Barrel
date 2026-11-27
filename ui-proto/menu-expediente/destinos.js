/* UI08. Ficha de demonstração em memória, independente do save Godot.
 * Fontes: jogo.gd, feel.gd, telas/{arvore,armario,coach}.gd, local/laudo.gd,
 * dados/narrativa.json e evidencias/ui-agencia/qa-mesa.log.
 */
(() => {
  'use strict';

  const expediente = { semana: 1, dia: 1, cota: 1124, total: 0, economias: 1000, horas: 48 };
  const cursos = new Set();
  const niveis = { esfregao: 0, martelo: 0, fole: 0, balde: -1, carrinho: -1 };
  const maleta = new Set();
  const metas = new Set();
  let trocaUsada = false;
  const formato = new Intl.NumberFormat('pt-BR');
  const coroas = valor => formato.format(valor) + ' coroas';

  const trilhas = {
    'Lábia': [
      ['lupa', 'Lupa do Corretor', 9, 'A tecla F destaca as provas por 3 segundos. A lupa recarrega em 20 segundos.'],
      ['gato', 'Culpar o Gato', 14, 'A prova esquecida mais cara é atribuída ao gato e sai do pagamento.'],
      ['relogio', 'Relógio de Bolso', 20, 'Segurar T interrompe o relógio por 10 segundos, uma vez por contrato.'],
      ['letra', 'Letra Miúda', 27, 'Uma prova dourada vale o triplo.'],
      ['ouro', 'Carimbo de Ouro', 36, 'Um laudo sem provas restantes dobra a comissão.'],
      ['duplo', 'Contrato Duplo', 50, 'Abre um quarto chamado na mesa, com dois acontecimentos na mesma visita.']
    ],
    'Folha': [
      ['com11', 'Comissão de 11%', 25, 'A participação sobre o valor que a empresa deixa de pagar sobe de 10% para 11%.'],
      ['com12', 'Comissão de 12%', 45, 'A participação sobre o valor que a empresa deixa de pagar sobe de 11% para 12%.']
    ],
    'Escritório': [
      ['cafe', 'Café do Escritório', 7, 'Você corre mais rápido nos primeiros 20 segundos de cada contrato.'],
      ['rato', 'Rato Faxineiro', 14, 'O rato come os restos pequenos que encontra pelo caminho.'],
      ['juninho', 'Juninho Ajudante', 20, 'Juninho leva à fornalha os restos que você deixa perto da porta.'],
      ['corvo', 'Corvo Fofoqueiro', 27, 'Nos últimos 30 segundos, o corvo pousa perto das provas que ficaram.'],
      ['primo', 'Primo Marceneiro', 34, 'Você chega ao local com um dano já consertado.'],
      ['lareira', 'Escritório com Lareira', 45, 'Na escolha de cláusulas da semana, você recebe quatro opções.']
    ]
  };

  const ferramentas = {
    esfregao: ['Esfregão', [0, 300, 600], ['Remove manchas.', 'Faixa de limpeza 50% mais larga.', 'Faixa de limpeza duas vezes mais larga.']],
    martelo: ['Martelo', [0, 350, 650], ['Prega um prego por acerto.', 'Um acerto perfeito prega dois pregos.', 'Um acerto bom ou perfeito prega dois pregos.']],
    fole: ['Fole', [0, 300, 550], ['Aviva o fogo para queimar provas.', 'Exige 25% menos bombadas.', 'Exige metade das bombadas e funciona em tochas e lampiões.']],
    balde: ['Balde', [150, 300, 500], ['Transporta até três restos por viagem.', 'Transporta até quatro restos por viagem.', 'Transporta até cinco restos por viagem.']],
    carrinho: ['Carrinho de Mão', [350, 450, 650], ['Transporta o salvado à velocidade normal e dobra sua resistência a batidas.', 'O salvado suporta três vezes o limite de impacto.', 'O salvado suporta quatro vezes o limite de impacto.']]
  };
  const opcionais = ['balde', 'carrinho'];
  const ofertas = [
    ['manchas', 'Esfregar manchas', 500, 200],
    ['restos', 'Jogar restos fora', 300, 240],
    ['pregos', 'Pregar pregos', 1000, 200],
    ['guardados', 'Guardar objetos', 300, 180],
    ['queimados', 'Queimar provas', 100, 200]
  ];
  const chamados = [
    ['Forja', 'Slime', 4510, 'Mestre Ulrich registrou a entrada de um slime. Há poças de gosma e objetos grudados na Forja.'],
    ['Porto', 'Dragão', 4760, 'Há vestígios de dragão nas docas. A maré muda por onde é possível passar.'],
    ['Mansão', 'Roubo', 6440, 'O roubo deixou um rastro na propriedade. O chamado arriscado valoriza as provas e mantém o prazo.']
  ];
  const nomes = { chamados: 'Quadro de Chamados', arvore: 'Plano de Carreira', preparo: 'Equipamentos', arquivo: 'Arquivo de Investigação', metas: 'Metas do Coach' };

  function el(tag, classe, texto) {
    const node = document.createElement(tag);
    if (classe) node.className = classe;
    if (texto != null) node.textContent = texto;
    return node;
  }

  function botao(nome, classe, acao, chave, desativado = false) {
    const b = el('button', classe, nome);
    b.type = 'button';
    b.disabled = desativado;
    if (chave) b.dataset.foco = chave;
    b.addEventListener('click', acao);
    return b;
  }

  function abrir(id, host, voltar, rotuloVoltar = 'Voltar ao menu') {
    if (!Object.hasOwn(nomes, id)) return;
    let ramo = 'Lábia';
    let selecao = 0;
    let fase = 'lista';
    const pagina = el('section', 'destino');
    pagina.dataset.destino = id;
    const cab = el('header', 'cab-destino');
    const titulo = el('h2', '', nomes[id]);
    titulo.tabIndex = -1;
    cab.append(titulo);
    const corpo = el('div', 'corpo-destino');
    const status = el('p', 'estado');
    status.setAttribute('role', 'status');
    const rodape = el('footer', 'rodape-destino');
    rodape.append(botao(rotuloVoltar, 'voltar', voltar, 'voltar'));
    pagina.append(cab, corpo, status, rodape);
    function montar(foco) {
      host.pbVoltar = voltar;
      host.replaceChildren(pagina);
      atualizar(foco);
    }

    function atualizar(foco, aviso = '') {
      cab.replaceChildren(titulo);
      corpo.replaceChildren();
      mostrar[id]();
      status.textContent = aviso;
      const alvo = [...pagina.querySelectorAll('[data-foco]')].find(b => b.dataset.foco === foco && !b.disabled);
      (alvo || titulo).focus({ preventScroll: true });
    }
    function subtitulo(texto) { cab.append(el('p', 'subtitulo', texto)); }
    function recurso(texto) { corpo.append(el('p', 'recursos', texto)); }
    function lista(rotulo) {
      const grupo = el('div', 'linhas');
      grupo.setAttribute('role', 'group');
      grupo.setAttribute('aria-label', rotulo);
      corpo.append(grupo);
      return grupo;
    }
    function linha(grupo, nome, info, i) {
      const chave = 'item-' + i;
      const b = botao('', 'linha', () => { selecao = i; atualizar(chave); }, chave);
      b.setAttribute('aria-pressed', String(i === selecao));
      b.append(el('strong', '', nome), el('span', '', info));
      grupo.append(b);
      return b;
    }
    function abas(opcoes, atual, escolher) {
      const grupo = el('div', 'abas');
      grupo.setAttribute('role', 'group');
      grupo.setAttribute('aria-label', 'Seções');
      for (const opcao of opcoes) {
        const b = botao(opcao, '', () => { escolher(opcao); atualizar('aba-' + opcao); }, 'aba-' + opcao);
        b.setAttribute('aria-pressed', String(atual === opcao));
        grupo.append(b);
      }
      corpo.append(grupo);
    }
    function detalhe(nome, texto) {
      const bloco = el('section', 'detalhe');
      bloco.append(el('h3', '', nome));
      if (texto) bloco.append(el('p', '', texto));
      corpo.append(bloco);
      return bloco;
    }
    function dados(bloco, pares) {
      const dl = el('dl', 'valores');
      for (const [campo, valor] of pares) {
        dl.append(el('dt', '', campo), el('dd', '', valor));
      }
      bloco.append(dl);
    }
    function acoes(bloco, ...botoes) {
      const grupo = el('div', 'acoes');
      grupo.append(...botoes);
      bloco.append(grupo);
    }

    function carreira() {
      subtitulo('Rosana do RH · Banco de horas');
      recurso(expediente.horas + ' h disponíveis');
      abas(Object.keys(trilhas), ramo, valor => { ramo = valor; selecao = 0; });
      const grupo = lista('Cursos de ' + ramo);
      grupo.className = 'trilha';
      const trilha = trilhas[ramo];
      trilha.forEach(([chave, nome, custo], i) => {
        const adquirido = cursos.has(chave);
        const requer = i > 0 && !cursos.has(trilha[i - 1][0]);
        const estado = adquirido ? 'Concluído' : (requer ? 'Bloqueado' : 'Disponível');
        const no = linha(grupo, nome, custo + ' h · ' + estado, i);
        no.className = 'no ' + (adquirido ? 'adquirido' : (requer ? 'requer' : 'aberto'));
        const marca = el('i', 'marca-no', adquirido ? '✓' : String(i + 1));
        marca.setAttribute('aria-hidden', 'true');
        no.prepend(marca);
        no.setAttribute('aria-label', nome + ', ' + custo + ' horas. ' + (requer ? 'Requer ' + trilha[i - 1][1] : estado));
      });
      const [chave, nome, custo, efeito] = trilha[selecao];
      const anterior = trilha[selecao - 1];
      const requer = anterior && !cursos.has(anterior[0]);
      const bloco = detalhe(nome, efeito);
      let legenda = 'Cursar por ' + custo + ' h';
      if (cursos.has(chave)) legenda = 'Curso concluído';
      else if (requer) legenda = 'Requer ' + anterior[1];
      else if (expediente.horas < custo) legenda = 'Faltam ' + (custo - expediente.horas) + ' h';
      const compra = botao(legenda, 'principal', () => {
        expediente.horas -= custo;
        cursos.add(chave);
        atualizar('item-' + selecao, nome + ' concluído.');
      }, 'comprar', cursos.has(chave) || Boolean(requer) || expediente.horas < custo);
      acoes(bloco, compra);
    }

    function equipamentos() {
      subtitulo('Venda da Edna · Preparação antes da assinatura');
      recurso(coroas(expediente.economias) + ' disponíveis');
      const ids = Object.keys(ferramentas);
      const grupo = lista('Ferramentas');
      ids.forEach((chave, i) => {
        const nivel = niveis[chave];
        const uso = opcionais.includes(chave) ? (maleta.has(chave) ? 'Na maleta' : 'Opcional') : 'Kit básico';
        linha(grupo, ferramentas[chave][0], (nivel < 0 ? 'À venda' : 'Nível ' + nivel) + ' · ' + uso, i);
      });
      const chave = ids[selecao];
      const [nome, precos, efeitos] = ferramentas[chave];
      const nivel = niveis[chave];
      const preco = precos[nivel + 1];
      const bloco = detalhe(nome, efeitos[Math.max(nivel, 0)]);
      if (nivel >= 0 && preco !== undefined) bloco.append(el('p', '', 'Próxima melhoria: ' + efeitos[nivel + 1]));
      const compra = botao(preco === undefined ? 'Nível máximo' : (nivel < 0 ? 'Comprar · ' : 'Melhorar · ') + coroas(preco), 'principal', () => {
        expediente.economias -= preco;
        niveis[chave]++;
        if (nivel < 0 && maleta.size < 2) maleta.add(chave);
        atualizar('item-' + selecao, nome + (nivel < 0 ? ' comprado.' : ' melhorado.'));
      }, 'comprar', preco === undefined || preco > expediente.economias);
      const botoes = [compra];
      if (opcionais.includes(chave) && nivel >= 0) {
        const leva = maleta.has(chave);
        botoes.push(botao(leva ? 'Retirar da maleta' : 'Levar na maleta', '', () => {
          if (leva) maleta.delete(chave);
          else maleta.add(chave);
          atualizar('equipar', leva ? 'Equipamento retirado.' : 'Equipamento na maleta.');
        }, 'equipar', !leva && maleta.size >= 2));
      }
      acoes(bloco, ...botoes);
      if (preco !== undefined && preco > expediente.economias) bloco.append(el('p', '', 'Faltam ' + coroas(preco - expediente.economias) + '.'));
      const carga = [...maleta].map(x => ferramentas[x][0]).join(', ');
      bloco.append(el('p', '', 'Maleta ' + maleta.size + '/2 · ' + (carga || 'Vazia')));
    }

    function objetivos() {
      subtitulo('Coach Max · Cinco ofertas para a semana');
      recurso(metas.size + '/3 metas ativas · ' + (trocaUsada ? 'Troca utilizada' : 'Uma troca disponível'));
      const grupo = lista('Metas oferecidas');
      ofertas.forEach(([chave, nome, alvo], i) => linha(grupo, nome, '0/' + formato.format(alvo) + ' · ' + (metas.has(chave) ? 'Ativa' : 'Disponível'), i));
      const [chave, nome, alvo, horas] = ofertas[selecao];
      const ativa = metas.has(chave);
      const bloco = detalhe(nome, 'O Coach credita horas pelo progresso em cada contrato. Ao atingir ' + formato.format(alvo) + ', a meta triplica.');
      dados(bloco, [['Crédito até o primeiro alvo', horas + ' h']]);
      let rotulo = ativa ? 'Largar meta' : 'Assumir meta';
      if (ativa && trocaUsada) rotulo = 'Troca da semana utilizada';
      if (!ativa && metas.size >= 3) rotulo = 'Três metas já ativas';
      acoes(bloco, botao(rotulo, 'principal', () => {
        if (ativa) { metas.delete(chave); trocaUsada = true; }
        else metas.add(chave);
        atualizar('item-' + selecao, nome + (ativa ? ' saiu das metas ativas.' : ' entrou nas metas ativas.'));
      }, 'meta', ativa ? trocaUsada : metas.size >= 3));
    }

    function mesa() {
      const [local, sinistro, pedido, texto] = chamados[selecao];
      if (fase === 'lista') {
        subtitulo('Semana 1 · Primeiro dia de vistoria');
        const grupo = lista('Chamados disponíveis');
        chamados.forEach(([lugar, caso, valor], i) => linha(grupo, lugar + ' · ' + caso, (i === 2 ? 'Arriscado · ' : '') + coroas(valor), i));
        const bloco = detalhe(local + ' · ' + sinistro, texto);
        dados(bloco, [['Pedido do segurado', coroas(pedido)], ['Prazo', '1 min 40 s'], ['Porte', 'Pequeno']]);
        acoes(bloco, botao('Conferir contrato', 'principal', () => { fase = 'ficha'; atualizar('laudo'); }, 'conferir'));
        return;
      }
      subtitulo('Ficha de exemplo · ' + local + ' · ' + sinistro);
      const pct = cursos.has('com12') ? 12 : (cursos.has('com11') ? 11 : 10);
      if (fase === 'ficha') {
        const bloco = detalhe('Contrato de vistoria', 'Ao assinar no jogo, você entra no local. O fiscal calcula o pagamento pelas provas que encontrar quando o sino tocar ou o prazo acabar.');
        const carga = [...maleta].map(chave => ferramentas[chave][0]).join(', ');
        dados(bloco, [['Pedido', coroas(pedido)], ['Participação do perito', pct + '%'], ['Tempo no local', '100 segundos'], ['Maleta', carga || 'Sem ferramentas opcionais']]);
        acoes(bloco, botao('Ver laudo de exemplo', 'principal', () => { fase = 'laudo'; atualizar('mesa'); }, 'laudo'),
          botao('Preparar maleta', '', () => abrir('preparo', host, () => montar('preparar'), 'Voltar à ficha'), 'preparar'),
          botao('Rever chamados', '', () => { fase = 'lista'; atualizar('item-' + selecao); }, 'mesa'));
      } else {
        const bloco = detalhe('Laudo do Fiscal', 'Exemplo de pagamento parcial. O fiscal encontrou provas no valor de 1.000 coroas. Não houve adicionais.');
        dados(bloco, [['Pedido inicial', coroas(pedido)], ['Pago ao segurado', coroas(1000)], ['Comissão do perito · ' + pct + '%', coroas(Math.round((pedido - 1000) * pct / 100))]]);
        bloco.append(el('p', '', 'Após os dois primeiros laudos, escolha uma cláusula. O terceiro fecha a semana e verifica a cota.'));
        acoes(bloco, botao('Rever chamados', 'principal', () => { fase = 'lista'; atualizar('item-' + selecao); }, 'mesa'));
      }
    }

    function arquivo() {
      subtitulo('Objetos com dono · Registro fotográfico');
      const bloco = detalhe('Cartola do Barão', 'Cartola, tamanho GGG. O salvado chegou inteiro à carroça e o objeto foi registrado no escritório.');
      dados(bloco, [['Identificação', 'Barão Hogsworth'], ['Ficha', '01 · Exemplo de descoberta']]);
      if (fase === 'consulta') {
        bloco.append(el('p', '', 'Leve à carroça um artefato com etiqueta de dono. A foto entra no arquivo e o interrogatório acontece na volta ao escritório.'));
      }
      acoes(bloco, botao(fase === 'consulta' ? 'Fechar orientação' : 'Como registrar uma descoberta', 'principal', () => {
        fase = fase === 'consulta' ? 'lista' : 'consulta';
        atualizar('consulta');
      }, 'consulta'));
    }

    const mostrar = { chamados: mesa, arvore: carreira, preparo: equipamentos, metas: objetivos, arquivo };
    montar();
  }

  window.PBDestinos = Object.freeze({ abrir, resumo: () => ({ ...expediente }) });
})();
