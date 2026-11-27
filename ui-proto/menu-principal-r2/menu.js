(() => {
  const $ = id => document.getElementById(id);
  const key = 'pork-barrel.title-study.v2';
  const defaults = { language:'pt', volume:.8, fov:80, sensitivity:.12, headBob:true, help:true };
  let saved = {};
  try { saved = JSON.parse(localStorage.getItem(key) || '{}') || {}; } catch {}
  const settings = {...defaults, ...saved};
  if (!['pt','en'].includes(settings.language)) settings.language = 'pt';
  const choices = [...document.querySelectorAll('.choice')];
  const t = (pt,en) => settings.language === 'pt' ? pt : en;
  let audio;
  function sound() {
    const api = window.AudioContext || window.webkitAudioContext;
    if (!api || settings.volume <= 0) return;
    audio ||= new api();
    if (audio.state === 'suspended') audio.resume().catch(() => {});
    const source = audio.createBufferSource();
    const duration = .085;
    source.buffer = audio.createBuffer(1, Math.ceil(audio.sampleRate * duration), audio.sampleRate);
    const samples = source.buffer.getChannelData(0);
    for (let i = 0; i < samples.length; i++) samples[i] = Math.random() * 2 - 1;
    const filter = audio.createBiquadFilter();
    filter.type = 'lowpass'; filter.frequency.value = 1200;
    const gain = audio.createGain();
    gain.gain.setValueAtTime(Math.max(.002, settings.volume*.36), audio.currentTime);
    gain.gain.exponentialRampToValueAtTime(.001, audio.currentTime+duration);
    source.connect(filter).connect(gain).connect(audio.destination);
    source.start();
  }
  function render() {
    document.documentElement.lang = t('pt-BR','en');
    $('commands').setAttribute('aria-label',t('Menu principal','Main menu'));
    const names = [t('Jogar','Play'),t('Configurações','Settings'),t('Créditos','Credits')];
    choices.forEach((b,i) => b.querySelector('span').textContent = names[i]);
    $('chooseHint').textContent = t('Selecionar','Select');
    $('acceptHint').textContent = t('Confirmar','Confirm');
    $('endLabel').textContent = t('Forja · Captura do jogo','Forge · Gameplay still');
    $('return').textContent = t('Voltar ao menu','Back to menu');
  }
  window.PB = { get language(){return settings.language;}, settings, t, sound, render,
    save(){try {localStorage.setItem(key,JSON.stringify(settings));} catch {}}
  };
  function select(button) {
    choices.forEach(b => b.toggleAttribute('data-selected',b === button));
  }
  for (const b of choices) {
    b.addEventListener('focus',() => select(b));
    b.addEventListener('pointermove',e => {
      if (e.pointerType === 'mouse' && document.activeElement !== b) b.focus({preventScroll:true});
    });
    b.addEventListener('click',() => {
      b.focus();
      if (b.id === 'play') {
        sound();
        $('transition').showModal();
        $('return').focus();
      } else {
        window.openPBPanel(b.id);
      }
    });
  }
  $('commands').addEventListener('keydown',e => {
    const current = choices.indexOf(document.activeElement);
    const delta = e.key === 'ArrowUp' ? -1 : e.key === 'ArrowDown' ? 1 : 0;
    if (delta || e.key === 'Home' || e.key === 'End') {
      e.preventDefault();
      const index = e.key === 'Home' ? 0 : e.key === 'End' ? 2 : (current + delta + choices.length) % choices.length;
      choices[index].focus();
    }
  });
  $('return').onclick = () => $('transition').close();
  $('transition').addEventListener('close',() => $('play').focus());
  render();
  $('play').focus({preventScroll:true});
})();
