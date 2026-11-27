const byId = id => document.getElementById(id);
const copy = {
  en: {
    department: 'Royal claims office', edition: ['Letter from the director','Claims intake'],
    motto: 'Your claim is in good hooves.', play: 'Start shift', sound: 'Sound', language: 'EN ⇄ PT',
    imprint: ['Office of the Baron','Policyholders’ counter'], fig: ['Baron Hogsworth','The royal claims window'],
    alt: ['The Baron pins a single gold coin to a burnt policy with his hoof.','A soot-covered blacksmith waits at a stone window. Outside, a dragon flies over the burning forge.'],
    volume:'Volume', test:'Test stamp', close:'Close', file:'Claim 001 / The forge', sceneTitle:'Before the inspector',
    next:'Turn page', end:'Back to cover', count:'Panel', voices:['Blacksmith','Baron Hogsworth','Junior adjuster'],
    lines:['I kept the horseshoe. As proof.','Has the inspector seen the soot?','I’ll take the brush, sir.'],
    drawings:['A blacksmith holds out a scorched horseshoe.','The Baron glances down at the claim, his face gone dark.','The adjuster lifts a brush from the wall beside a bucket.'],
  },
  pt: {
    department: 'Seguradora do Reino', edition: ['Carta da diretoria','Entrada de sinistros'],
    motto: 'Seu pedido esta em boas patas.', play: 'Iniciar turno', sound: 'Som', language: 'PT ⇄ EN',
    imprint: ['Gabinete do Barao','Balcao do segurado'], fig:['Barao Torresmo','Guiche de sinistros'],
    alt: ['O Barão prende uma única moeda contra a apólice queimada com o casco.','Um ferreiro coberto de fuligem espera no guichê. Lá fora, um dragão sobrevoa a forja em chamas.'],
    volume:'Volume',test:'Ouvir carimbo',close:'Fechar',file:'Sinistro 001 / A forja',sceneTitle:'Antes do fiscal',
    next:'Virar pagina',end:'Voltar a capa',count:'Quadro',voices:['Ferreiro','Barao Torresmo','Perito junior'],
    lines:['Guardei a ferradura. Como prova.','O fiscal ja viu a fuligem?','Vou levar a escova, senhor.'],
    drawings:['O ferreiro estende uma ferradura chamuscada.','O Barão olha a apólice. A sombra fecha em torno dos olhos.','O perito pega a escova junto ao balde.'],
  }
};
const view = new URLSearchParams(location.search);
let lang = view.get('lang') === 'pt' ? 'pt' : 'en';
let cover = view.get('cover') === 'b' ? 1 : 0;
let panel = 0;
let audio;
let level = 0.65;

// Foley curto e mono. O ruído filtrado faz o atrito, o tom grave faz a madeira.
function foley(kind) {
  const Audio = window.AudioContext || window.webkitAudioContext;
  if (!Audio || level === 0) return;
  audio ||= new Audio();
  if (audio.state === 'suspended') audio.resume().catch(() => {});
  const now = audio.currentTime;
  const stamp = kind === 'stamp';
  const duration = stamp ? 0.11 : 0.17;
  const samples = audio.createBuffer(1, Math.ceil(audio.sampleRate * duration), audio.sampleRate);
  const data = samples.getChannelData(0);
  for (let i = 0; i < data.length; i++) data[i] = Math.random() * 2 - 1;
  const noise = audio.createBufferSource();
  noise.buffer = samples;
  const filter = audio.createBiquadFilter();
  filter.type = 'bandpass';
  filter.frequency.setValueAtTime(stamp ? 1100 : 2600, now);
  filter.frequency.exponentialRampToValueAtTime(stamp ? 340 : 950, now + duration);
  const gain = audio.createGain();
  gain.gain.setValueAtTime(0.001, now);
  gain.gain.exponentialRampToValueAtTime(level * (stamp ? 0.56 : 0.24) + 0.001, now + 0.006);
  gain.gain.exponentialRampToValueAtTime(0.001, now + duration);
  noise.connect(filter).connect(gain).connect(audio.destination);
  noise.start(now);
  if (stamp) {
    const thump = audio.createOscillator();
    thump.frequency.setValueAtTime(124, now);
    thump.frequency.exponentialRampToValueAtTime(52, now + 0.08);
    thump.connect(gain); thump.start(now); thump.stop(now + 0.09);
  }
}
function paintScene() {
  const t = copy[lang];
  const panels = byId('panels');
  panels.replaceChildren();
  for (let i = 0; i < 3; i++) {
    const frame = document.createElement('figure');
    frame.className = 'panel' + (i > panel ? ' pending' : '') + (i === panel ? ' current' : '');
    if (i > panel) frame.setAttribute('aria-hidden','true');
    const drawing = document.createElement('div');
    drawing.className = 'drawing'; drawing.setAttribute('role','img'); drawing.setAttribute('aria-label',t.drawings[i]);
    const balloon = document.createElement('div');
    balloon.className = 'balloon'; balloon.textContent = t.lines[i];
    const name = document.createElement('figcaption');
    name.textContent = t.voices[i];
    frame.append(drawing,balloon,name); panels.append(frame);
  }
  byId('counter').textContent = t.count + ' 0' + (panel + 1) + ' / 03';
  byId('next').textContent = (panel === 2 ? t.end : t.next) + ' →';
}
function paint() {
  const t = copy[lang];
  document.documentElement.lang = lang === 'pt' ? 'pt-BR' : 'en';
  byId('book').dataset.cover = cover === 0 ? 'a' : 'b';
  byId('coverA').setAttribute('aria-pressed',String(!cover));
  byId('coverB').setAttribute('aria-pressed',String(!!cover));
  byId('portrait').src = 'arte/' + (cover ? 'guiche':'barao') + '.webp';
  byId('portrait').alt = t.alt[cover]; byId('caption').textContent = t.fig[cover];
  byId('fig').textContent = cover ? 'II' : 'I'; byId('lang').textContent = t.language;
  byId('lang').setAttribute('aria-label',lang === 'pt' ? 'Switch to English' : 'Mudar para português');
  document.querySelectorAll('[data-t]').forEach(el => {
    const value = t[el.dataset.t]; el.textContent = Array.isArray(value) ? value[cover] : value;
  });
  document.querySelectorAll('.x').forEach(el => el.setAttribute('aria-label',t.close));
  paintScene();
}
byId('coverA').onclick = () => {cover = 0; paint();};
byId('coverB').onclick = () => {cover = 1; paint();};
byId('lang').onclick = () => {lang = lang === 'en' ? 'pt' : 'en'; paint();};
byId('sound').onclick = () => {byId('audioDialog').showModal(); byId('volume').focus();};
byId('sample').onclick = () => foley('stamp');
byId('volume').oninput = event => {
  level = event.target.valueAsNumber / 100; byId('volValue').textContent = event.target.value + '%';
};
byId('start').onclick = () => {panel = 0; paintScene(); foley('paper'); byId('scene').showModal(); byId('next').focus();};
byId('next').onclick = () => {
  if (panel === 2) {byId('scene').close(); return;}
  panel++; paintScene(); foley(panel === 1 ? 'stamp' : 'paper');
};
paint();
