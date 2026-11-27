(() => {
  'use strict';

  const chave = 'UI08.preferencias';
  const iniciais = { volume: 80, dicas: true, fov: 80, sensibilidade: 0.12, balanco: true };
  const prefs = { ...iniciais };
  let audio;

  try {
    const salvo = JSON.parse(localStorage.getItem(chave));
    if (salvo && typeof salvo === 'object') {
      for (const [campo, min, max] of [['volume', 0, 100], ['fov', 70, 100], ['sensibilidade', 0.03, 0.4]]) {
        if (Number.isFinite(salvo[campo])) prefs[campo] = Math.min(max, Math.max(min, salvo[campo]));
      }
      for (const campo of ['dicas', 'balanco']) {
        if (typeof salvo[campo] === 'boolean') prefs[campo] = salvo[campo];
      }
    }
  } catch { /* A sessão ainda funciona com o armazenamento indisponível. */ }

  function aplicarDicas() {
    document.body.classList.toggle('sem-dicas', !prefs.dicas);
  }
  if (document.body) aplicarDicas();
  else document.addEventListener('DOMContentLoaded', aplicarDicas, { once: true });

  function gravar(campo, valor) {
    prefs[campo] = valor;
    if (campo === 'dicas') aplicarDicas();
    try { localStorage.setItem(chave, JSON.stringify(prefs)); }
    catch { /* Mantém a escolha na memória desta página. */ }
  }

  function elemento(tag, classe, texto) {
    const el = document.createElement(tag);
    if (classe) el.className = classe;
    if (texto !== undefined) el.textContent = texto;
    return el;
  }

  function botao(texto, classe, acao) {
    const el = elemento('button', classe, texto);
    el.type = 'button';
    el.addEventListener('click', acao);
    return el;
  }

  async function testarSom() {
    if (prefs.volume === 0) return 'Volume em 0%.';
    const Contexto = window.AudioContext || window.webkitAudioContext;
    if (!Contexto) return 'Áudio indisponível neste navegador.';
    try {
      audio ||= new Contexto();
      if (audio.state === 'suspended') await audio.resume();
      const inicio = audio.currentTime;
      const impacto = audio.createOscillator();
      const ganho = audio.createGain();
      impacto.type = 'triangle';
      impacto.frequency.setValueAtTime(178, inicio);
      impacto.frequency.exponentialRampToValueAtTime(62, inicio + 0.095);
      ganho.gain.setValueAtTime(0.001, inicio);
      ganho.gain.exponentialRampToValueAtTime(0.48 * prefs.volume / 100, inicio + 0.004);
      ganho.gain.exponentialRampToValueAtTime(0.001, inicio + 0.125);
      impacto.connect(ganho).connect(audio.destination);
      impacto.onended = () => { impacto.disconnect(); ganho.disconnect(); };
      impacto.start(inicio);
      impacto.stop(inicio + 0.13);
      return '';
    } catch { return 'O navegador não conseguiu reproduzir o som.'; }
  }

  function regua(campo, nome, min, max, passo, formatar) {
    const linha = elemento('div', 'linha');
    const id = 'pref-' + campo;
    const label = elemento('label', '', nome);
    label.htmlFor = id;
    const input = elemento('input');
    Object.assign(input, { id, type: 'range', min, max, step: passo, value: prefs[campo] });
    const saida = elemento('output');
    saida.htmlFor.add(id);
    function mostrar() {
      saida.value = formatar(input.valueAsNumber);
      input.setAttribute('aria-valuetext', saida.value);
    }
    mostrar();
    input.addEventListener('input', () => { gravar(campo, input.valueAsNumber); mostrar(); });
    linha.append(label, input, saida);
    return linha;
  }

  function alternancia(campo, nome) {
    const linha = elemento('label', 'linha');
    const input = elemento('input');
    input.type = 'checkbox';
    input.checked = prefs[campo];
    input.addEventListener('change', () => gravar(campo, input.checked));
    linha.append(elemento('span', '', nome), input);
    return linha;
  }

  function configuracoes(host) {
    const abas = elemento('div', 'abas');
    abas.setAttribute('role', 'tablist');
    abas.setAttribute('aria-label', 'Categorias de configurações');
    const miolo = elemento('div', 'linhas');
    miolo.id = 'pref-conteudo';
    miolo.setAttribute('role', 'tabpanel');
    const nomes = ['Geral', 'Câmera'];
    const botoes = nomes.map((nome, i) => {
      const b = botao(nome, '', () => selecionar(i, true));
      b.id = 'pref-aba-' + i;
      b.setAttribute('role', 'tab');
      b.setAttribute('aria-controls', miolo.id);
      b.addEventListener('keydown', (ev) => {
        let alvo;
        if (ev.key === 'Home') alvo = 0;
        else if (ev.key === 'End') alvo = nomes.length - 1;
        else if (ev.key === 'ArrowLeft' || ev.key === 'ArrowRight') alvo = 1 - i;
        else return;
        ev.preventDefault();
        selecionar(alvo, true);
      });
      abas.append(b);
      return b;
    });
    function selecionar(i, focar) {
      botoes.forEach((b, j) => {
        b.setAttribute('aria-selected', String(i === j));
        b.classList.toggle('ativa', i === j);
        b.tabIndex = i === j ? 0 : -1;
      });
      miolo.setAttribute('aria-labelledby', botoes[i].id);
      if (i === 0) {
        const amostra = elemento('div', 'linha');
        const status = elemento('span');
        status.setAttribute('role', 'status');
        amostra.append(botao('Testar som', '', async () => { status.textContent = await testarSom(); }), status);
        miolo.replaceChildren(
          regua('volume', 'Volume', 0, 100, 5, v => v + '%'),
          amostra, alternancia('dicas', 'Mostrar dicas de teclas')
        );
      } else {
        const decimal = new Intl.NumberFormat('pt-BR', { minimumFractionDigits: 2, maximumFractionDigits: 2 });
        miolo.replaceChildren(
          elemento('p', '', 'Simulação das preferências da câmera do jogo.'),
          regua('fov', 'Campo de visão', 70, 100, 1, v => v + '°'),
          regua('sensibilidade', 'Sensibilidade do mouse', 0.03, 0.4, 0.01, v => decimal.format(v)),
          alternancia('balanco', 'Balanço ao caminhar')
        );
      }
      if (focar) botoes[i].focus();
    }
    selecionar(0, false);
    host.append(abas, miolo);
  }

  function creditos(host) {
    const lista = elemento('dl', 'linhas');
    for (const [termo, valor] of [
      ['Motor do jogo', 'Godot Engine 4.6'],
      ['Título', 'Anton · The Anton Project Authors · SIL OFL 1.1'],
      ['Interface', 'Barlow Condensed · The Barlow Project Authors · SIL OFL 1.1']
    ]) {
      const linha = elemento('div', 'linha');
      linha.append(elemento('dt', '', termo), elemento('dd', '', valor));
      lista.append(linha);
    }
    host.append(lista);
  }

  function abrir(id, host, voltar) {
    if (id !== 'config' && id !== 'creditos') return;
    host.replaceChildren(elemento('h2', 'subtitulo', id === 'config' ? 'Configurações' : 'Créditos'));
    if (id === 'config') configuracoes(host);
    else creditos(host);
    const saida = botao('Voltar', 'voltar', voltar);
    host.append(saida);
    (host.querySelector('[aria-selected="true"]') || saida).focus();
  }

  window.PBPreferencias = { abrir, volume: () => prefs.volume / 100, testarSom };
})();
