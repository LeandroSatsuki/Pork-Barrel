// Field kit and starting states from jogo.gd, telas/armario.gd and txt.gd.
// Four plates project the textured GLBs used in the player's hand. The barrow
// uses the game's equipment pictogram; its effect is applied to salvage movement.
(() => {
  'use strict';

  const tools = [
    {
      id: 'esfregao', name: ['Esfregão', 'Mop'],
      use: ['Remove manchas e marcas de queimadura do piso.', 'Scrubs stains and scorch marks off the floor.'],
      levels: [
        ['Largura de limpeza normal.', 'Standard cleaning width.'],
        ['Faixa de limpeza 1,5× mais larga.', 'Cleans a 1.5× wider strip.'],
        ['Faixa de limpeza 2× mais larga.', 'Cleans a 2× wider strip.']
      ]
    },
    {
      id: 'martelo', name: ['Martelo', 'Hammer'],
      use: ['Prega as tábuas que sustentam um reparo.', 'Drives nails to secure a repair.'],
      levels: [
        ['Um prego por martelada.', 'One nail per hit.'],
        ['Martelada perfeita prega dois.', 'A perfect hit drives two nails.'],
        ['Uma boa martelada também prega dois.', 'A good hit also drives two nails.']
      ]
    },
    {
      id: 'fole', name: ['Fole', 'Bellows'],
      use: ['Aviva o fogo para queimar objetos.', 'Stokes a fire to burn objects.'],
      levels: [
        ['Queima com oito bombadas.', 'Burns an item in eight pumps.'],
        ['Seis bombadas.', 'Six pumps.'],
        ['Quatro bombadas. Também funciona em tochas.', 'Four pumps. Also works at torches.']
      ]
    },
    {
      id: 'balde', name: ['Balde', 'Bucket'], optional: true,
      use: ['Reúne vários restos para um único descarte.', 'Collects several scraps for a single disposal trip.'],
      levels: [
        ['Leva três restos por viagem.', 'Carries three scraps per trip.'],
        ['Leva quatro restos.', 'Carries four scraps.'],
        ['Leva cinco restos.', 'Carries five scraps.']
      ]
    },
    {
      id: 'carrinho', name: ['Carrinho', 'Barrow'], optional: true,
      use: ['Transporta o salvado à velocidade normal e amortece impactos.', 'Moves salvage at walking speed and cushions impacts.'],
      levels: [
        ['O salvado suporta o dobro do impacto.', 'Salvage withstands twice the impact.'],
        ['Suporta 3× o impacto.', 'Withstands 3× the impact.'],
        ['Suporta 4× o impacto.', 'Withstands 4× the impact.']
      ]
    }
  ];

  let selected = tools[0];

  function element(tag, className, text) {
    const node = document.createElement(tag);
    node.className = className;
    if (text) node.textContent = text;
    return node;
  }

  function illustration(item) {
    const path = 'arte/kit-' + item.id + '.png';
    const image = element('img', 'arm-tool-art');
    image.src = window.PBAsset?.[path] || path;
    image.alt = '';
    return image;
  }

  function render(host, {lang}) {
    const language = lang === 'en' ? 1 : 0;
    const t = (pt, en) => [pt, en][language];
    const room = element('section', 'arm-room');
    const casework = element('div', 'arm-cabinet');
    const heading = element('h1', 'arm-heading', t('Armário de campo', 'Field locker'));
    casework.append(element('p', 'arm-clerk', t('Edna · Suprimentos', 'Edna · Supply')), heading);
    const tray = element('div', 'arm-tray');
    tray.setAttribute('role', 'group');
    tray.setAttribute('aria-label', t('Selecionar ferramenta', 'Select a tool'));
    const plate = element('div', 'arm-plate');
    plate.id = 'arm-tool-details';
    plate.setAttribute('aria-live', 'polite');
    plate.setAttribute('aria-atomic', 'true');
    const buttons = [];

    function inspect(item) {
      selected = item;
      buttons.forEach((button, i) => button.setAttribute('aria-pressed', String(tools[i] === item)));
      const selectedArt = element('div', 'arm-display');
      selectedArt.append(illustration(item));
      const details = element('div', 'arm-paper');
      const state = item.optional
        ? t('Maleta opcional · 2 vagas', 'Optional case · 2 slots')
        : t('Kit padrão · vai sempre', 'Standard kit · always carried');
      details.append(element('p', 'arm-state', state), element('h2', 'arm-name', item.name[language]), element('p', 'arm-use', item.use[language]));
      if (item.optional) {
        const baseState = item.id === 'balde'
          ? t('Sem o balde, leva-se um resto por vez.', 'Without the bucket, carry one scrap at a time.')
          : t('Sem o carrinho, o salvado reduz o passo.', 'Without the barrow, salvage slows you down.');
        details.append(element('p', 'arm-initial', baseState));
      }
      const table = element('table', 'arm-levels');
      table.append(element('caption', '', t('Aprimoramentos', 'Upgrades')));
      const body = document.createElement('tbody');
      item.levels.forEach((level, i) => {
        const row = document.createElement('tr');
        const label = element('th', '', [t('Base', 'Base'), t('Nív. 1', 'Lv. 1'), t('Nív. 2', 'Lv. 2')][i]);
        label.scope = 'row';
        row.append(label, element('td', '', level[language]));
        body.append(row);
      });
      table.append(body);
      details.append(table);
      plate.replaceChildren(selectedArt, details);
    }

    tools.forEach((item, i) => {
      const button = element('button', 'arm-slot');
      button.type = 'button';
      button.setAttribute('aria-controls', plate.id);
      button.append(illustration(item), element('span', '', item.name[language]));
      button.onclick = () => inspect(item);
      button.onkeydown = event => {
        const next = {ArrowRight: (i+1)%tools.length, ArrowLeft: (i+tools.length-1)%tools.length, Home: 0, End: tools.length-1}[event.key];
        if (next === undefined) return;
        event.preventDefault();
        inspect(tools[next]);
        buttons[next].focus();
      };
      buttons.push(button);
      tray.append(button);
    });
    casework.append(tray);
    room.append(casework, plate);
    host.replaceChildren(room);
    inspect(selected);
  }

  window.ArmarioEdna = {render};
})();
