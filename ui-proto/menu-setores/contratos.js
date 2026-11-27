/* Mesa demonstrativa de evidencias/ui-agencia/qa-mesa.log.
 * Jogo.EMPRESA_X converte o pedido em valor exibido. A assinatura segue o
 * gesto de telas/escritorio.gd e não escreve no save nem abre a vistoria.
 */
(() => {
  'use strict';

  const offers = [
    { id: 'forja', place: ['A Forja', 'The Forge'], incident: ['Slime', 'Slime'], amount: 4510,
      insured: ['Mestre Ulrich', 'Master Ulrich'] },
    { id: 'porto', place: ['O Porto', 'The Harbor'], incident: ['Dragão', 'Dragon'], amount: 4760 },
    { id: 'mansao', place: ['Mansão do Barão', 'Baron’s Mansion'], incident: ['Roubo', 'Burglary'], amount: 6440, risky: true }
  ];
  const photos = {
    forja: '../../game/assets/identidade/locais/forja.webp',
    porto: '../../game/assets/identidade/locais/porto.webp',
    mansao: '../../game/assets/identidade/locais/mansao.webp'
  };
  const state = { index: 0, signed: false };
  const vectorNS = 'http://www.w3.org/2000/svg';

  function el(tag, className, text) {
    const node = document.createElement(tag);
    if (className) node.className = className;
    if (text) node.textContent = text;
    return node;
  }

  function signature() {
    const svg = document.createElementNS(vectorNS, 'svg');
    svg.setAttribute('class', 'claim-signature');
    svg.setAttribute('viewBox', '0 0 150 43');
    svg.setAttribute('width', '150');
    svg.setAttribute('height', '43');
    svg.setAttribute('aria-hidden', 'true');
    const path = document.createElementNS(vectorNS, 'path');
    path.setAttribute('d', 'M6 34 C22 22 45 -4 28 7 C19 13 17 31 24 30 C35 30 42 17 30 18 C48 9 51 18 42 26 C64 11 55 27 60 25 C65 23 71 13 67 23 C72 23 85 9 87 12 C85 15 75 26 83 24 L99 18 M42 34 C69 30 100 31 139 24');
    path.setAttribute('pathLength', '1');
    path.setAttribute('fill', 'none');
    path.setAttribute('stroke', 'currentColor');
    path.setAttribute('stroke-width', '2.4');
    path.setAttribute('stroke-linecap', 'round');
    path.setAttribute('stroke-linejoin', 'round');
    svg.append(path);
    return svg;
  }

  function render(host, options = {}) {
    const en = options.lang === 'en';
    const lang = en ? 1 : 0;
    const text = (ptBR, english) => en ? english : ptBR;
    const numbers = new Intl.NumberFormat(en ? 'en-US' : 'pt-BR');
    const desk = el('section', 'claims-desk');
    desk.setAttribute('aria-label', text('Contratos', 'Claims'));
    const list = el('div', 'claims-list');
    list.setAttribute('role', 'group');
    list.setAttribute('aria-label', text('Chamados disponíveis', 'Available claims'));
    const sheet = el('article', 'claim-sheet');
    sheet.setAttribute('aria-label', text('Ficha do sinistro', 'Claim file'));
    const cards = [];

    function pick(index, focus = false) {
      if (state.signed) return;
      state.index = index;
      update();
      if (focus) cards[index].focus();
    }

    offers.forEach((offer, index) => {
      const btn = el('button', 'claim-card');
      btn.type = 'button';
      btn.dataset.claim = offer.id;
      const img = el('img', 'claim-photo');
      img.src = options.images?.[offer.id] || photos[offer.id];
      img.alt = '';
      img.width = 224;
      img.height = 112;
      const label = el('span', 'claim-card-caption');
      label.append(el('strong', 'claim-place', offer.place[lang]), el('span', 'claim-type', offer.incident[lang]));
      btn.append(img, label);
      if (offer.risky) {
        const warning = el('span', 'claim-risk-tag', '!');
        const risk = text('Alto risco', 'High risk');
        warning.title = risk;
        warning.setAttribute('aria-label', risk);
        btn.append(warning);
      }
      btn.addEventListener('click', () => pick(index));
      btn.addEventListener('keydown', event => {
        const keys = ['ArrowLeft','ArrowRight','ArrowUp','ArrowDown','Home','End'];
        if (!keys.includes(event.key) || state.signed) return;
        event.preventDefault();
        event.stopPropagation();
        let next = index;
        if (event.key === 'Home') next = 0;
        else if (event.key === 'End') next = cards.length - 1;
        else {
          const step = ['ArrowRight','ArrowDown'].includes(event.key) ? 1 : -1;
          next = (index + cards.length + step) % cards.length;
        }
        pick(next, true);
      });
      cards.push(btn);
      list.append(btn);
    });

    function update(animate = false) {
      const offer = offers[state.index];
      cards.forEach((button, index) => {
        button.setAttribute('aria-pressed', String(index === state.index));
        button.disabled = state.signed && index !== state.index;
      });
      sheet.classList.toggle('is-signed', state.signed);
      const type = el('span', 'claim-doc-type', text('Ordem de vistoria', 'Inspection order'));
      const heading = el('h2', 'claim-title', offer.place[lang]);
      const incident = el('p', 'claim-incident', offer.incident[lang]);
      const fields = el('dl', 'claim-fields');
      const field = (label, value, key) => {
        const pair = el('div', 'claim-field');
        pair.dataset.field = key;
        pair.append(el('dt', '', label), el('dd', '', value));
        fields.append(pair);
      };
      field(text('Valor pedido', 'Claim amount'), numbers.format(offer.amount) + text(' coroas', ' crowns'), 'amount');
      field(text('Prazo', 'Time limit'), '1:40', 'time');
      field(text('Risco', 'Risk'), offer.risky ? text('Alto', 'High') : text('Normal', 'Standard'), 'risk');
      if (offer.insured) field(text('Segurado', 'Policyholder'), offer.insured[lang], 'insured');
      const auth = el('div', 'claim-auth');
      const sigLine = el('div', 'claim-sign-line');
      if (state.signed) {
        const trace = signature();
        sigLine.append(trace);
        if (animate && !matchMedia('(prefers-reduced-motion: reduce)').matches) {
          trace.firstChild.animate([{ strokeDasharray: '1', strokeDashoffset: '1' },{ strokeDasharray: '1', strokeDashoffset: '0' }], { duration: 500, easing: 'ease-in-out' });
        }
        const seal = el('img', 'claim-seal');
        seal.src = options.sealSrc || 'arte/selo-pb.svg';
        seal.alt = text('Vistoria autorizada', 'Inspection authorized');
        seal.width = 76;
        if (animate && !matchMedia('(prefers-reduced-motion: reduce)').matches) {
          seal.animate([{opacity:0,transform:'scale(1.16)'},{opacity:1,transform:'scale(1)'}], {duration:120,delay:510,fill:'backwards'});
        }
        auth.append(seal);
      }
      sigLine.append(el('small', 'claim-sign-label', text('Assinatura do perito', 'Adjuster signature')));
      auth.prepend(sigLine);
      const action = el('button', 'claim-sign', state.signed ? text('Rever chamados', 'Review claims') : text('Assinar vistoria', 'Sign work order'));
      action.type = 'button';
      action.addEventListener('click', () => {
        const signing = !state.signed;
        state.signed = signing;
        update(signing);
        if (signing) options.onSign?.(offer.id);
        (signing ? sheet.querySelector('.claim-sign') : cards[state.index]).focus({preventScroll:true});
      });
      const status = el('span', 'claim-status', state.signed ? text('Assinado · Prévia', 'Signed · Preview') : '');
      status.setAttribute('role', 'status');
      const fileNumber = el('span','claim-folio',String(state.index+1).padStart(2,'0')+' / 03');
      fileNumber.setAttribute('aria-label',text('Ficha ','File ')+(state.index+1)+text(' de 3',' of 3'));
      sheet.replaceChildren(type, fileNumber, heading, incident, fields, auth, status, action);
    }
    update();
    desk.append(list, sheet);
    host.replaceChildren(desk);
  }
  window.ClaimsDesk = { render };
})();
