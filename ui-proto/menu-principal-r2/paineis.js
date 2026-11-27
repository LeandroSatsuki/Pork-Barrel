(() => {
  'use strict';

  let panel;
  let origin;
  let kind;
  let tab = 'general';

  const t = (pt, en) => window.PB.t(pt, en);

  function node(tag, props = {}, children = []) {
    const element = document.createElement(tag);
    Object.assign(element, props);
    element.append(...children);
    return element;
  }

  function button(caption, onClick, className = '') {
    const control = node('button', { textContent: caption, type: 'button', className });
    control.addEventListener('click', onClick);
    return control;
  }

  function save(key, value) {
    window.PB.settings[key] = value;
    window.PB.save();
  }

  function slider(key, label, min, max, step, format) {
    const id = 'pb-' + key;
    const name = node('label', { htmlFor: id, textContent: label });
    const input = node('input', { id, type: 'range', min, max, step, value: window.PB.settings[key] });
    const readout = node('output', { textContent: format(input.valueAsNumber) });
    readout.htmlFor.add(id);
    const refresh = () => {
      const value = format(input.valueAsNumber);
      readout.value = value;
      input.setAttribute('aria-valuetext', value);
    };
    input.addEventListener('input', () => {
      refresh();
      save(key, input.valueAsNumber);
    });
    refresh();
    return node('div', { className: 'pb-setting pb-slider' }, [name, readout, input]);
  }

  function toggle(key, label) {
    const id = 'pb-' + key;
    const input = node('input', { id, type: 'checkbox', checked: Boolean(window.PB.settings[key]) });
    const state = node('span', { className: 'pb-switch-state' });
    state.setAttribute('aria-hidden', 'true');
    const refresh = () => {
      state.textContent = input.checked ? t('Ligado', 'On') : t('Desligado', 'Off');
    };
    refresh();
    input.addEventListener('change', () => {
      save(key, input.checked);
      refresh();
    });
    return node('label', { htmlFor: id, className: 'pb-setting pb-switch' }, [
      node('span', { textContent: label }), input, state
    ]);
  }

  function language() {
    const select = node('select', { id: 'pb-language' });
    select.append(new Option('Português', 'pt'), new Option('English', 'en'));
    select.value = window.PB.language;
    select.addEventListener('change', () => {
      save('language', select.value);
      window.PB.render();
      draw();
      panel.querySelector('#pb-language').focus();
    });
    return node('div', { className: 'pb-setting pb-language' }, [
      node('label', { htmlFor: select.id, textContent: t('Idioma', 'Language') }), select
    ]);
  }

  function controls() {
    const tabs = node('div', { className: 'pb-panel-tabs' });
    tabs.setAttribute('role', 'tablist');
    tabs.setAttribute('aria-label', t('Opções', 'Options'));
    const sections = [
      ['general', t('Geral', 'General')],
      ['camera', t('Câmera', 'Camera')]
    ];
    const changeTab = key => {
      tab = key;
      draw();
      panel.querySelector('#pb-tab-' + key).focus();
    };
    sections.forEach(([key, label], index) => {
      const item = button(label, () => changeTab(key));
      item.id = 'pb-tab-' + key;
      item.setAttribute('role', 'tab');
      item.tabIndex = tab === key ? 0 : -1;
      item.setAttribute('aria-selected', String(tab === key));
      item.setAttribute('aria-controls', 'pb-tab-content');
      item.addEventListener('keydown', ev => {
        let nextIndex;
        if (ev.key === 'ArrowRight' || ev.key === 'ArrowLeft') nextIndex = 1 - index;
        else if (ev.key === 'Home') nextIndex = 0;
        else if (ev.key === 'End') nextIndex = sections.length - 1;
        else return;
        ev.preventDefault();
        changeTab(sections[nextIndex][0]);
      });
      tabs.append(item);
    });
    const values = node('div', { className: 'pb-options', id: 'pb-tab-content' });
    values.setAttribute('role', 'tabpanel');
    values.setAttribute('aria-labelledby', 'pb-tab-' + tab);
    if (tab === 'general') {
      values.append(language());
      const volume = slider('volume', t('Volume geral', 'Master volume'), 0, 1, 0.05, v => Math.round(v * 100) + '%');
      const preview = button(t('Ouvir', 'Preview'), () => window.PB.sound(), 'pb-audio-sample');
      preview.setAttribute('aria-label', t('Ouvir uma amostra de som', 'Preview a sound'));
      volume.querySelector('label').after(preview);
      values.append(volume, toggle('help', t('Dicas de interação', 'Interaction hints')));
    } else {
      const number = new Intl.NumberFormat(window.PB.language, { minimumFractionDigits: 2, maximumFractionDigits: 2 });
      values.append(
        slider('fov', t('Campo de visão', 'Field of view'), 70, 100, 1, v => v + '°'),
        slider('sensitivity', t('Sensibilidade do mouse', 'Mouse sensitivity'), 0.03, 0.4, 0.01, v => number.format(v)),
        toggle('headBob', t('Balanço ao caminhar', 'Head bob'))
      );
    }
    return [tabs, values];
  }

  function credits() {
    const credit = (role, value, source = '') => {
      const description = node('dd', { textContent: value });
      if (source) description.append(node('small', { textContent: source }));
      return [node('dt', { textContent: role }), description];
    };
    return node('dl', { className: 'pb-credits' }, [
      ...credit(t('Motor do jogo', 'Game engine'), 'Godot 4.6'),
      ...credit(t('Letreiramento do título', 'Title lettering'), 'Anton', 'The Anton Project Authors · SIL OFL 1.1'),
      ...credit(t('Tipografia do menu', 'Menu typeface'), 'Barlow Condensed', 'The Barlow Project Authors · SIL OFL 1.1')
    ]);
  }

  function draw() {
    const settings = kind === 'settings';
    const title = node('h2', {
      id: 'pb-panel-title',
      textContent: settings ? t('Configurações', 'Settings') : t('Créditos', 'Credits')
    });
    const back = button(t('Voltar', 'Back'), () => panel.close(), 'pb-back');
    back.prepend(node('span', { textContent: '‹', ariaHidden: 'true' }));
    panel.replaceChildren(node('section', { className: 'pb-panel-sheet' }, [
      node('header', { className: 'pb-panel-header' }, [title]),
      ...(settings ? controls() : [credits()]),
      node('footer', { className: 'pb-panel-footer' }, [back])
    ]));
    panel.setAttribute('aria-labelledby', title.id);
  }

  window.openPBPanel = nextKind => {
    if (nextKind !== 'settings' && nextKind !== 'credits') return;
    panel = document.getElementById('panel');
    if (!panel || panel.open) return;
    origin = document.activeElement;
    kind = nextKind;
    tab = 'general';
    draw();
    panel.addEventListener('close', () => {
      const target = origin?.isConnected ? origin : document.getElementById(origin?.id);
      if (target instanceof HTMLElement) target.focus({ preventScroll: true });
    }, { once: true });
    panel.showModal();
    panel.querySelector(nextKind === 'settings' ? '[aria-selected="true"]' : '.pb-back').focus();
  };
})();
