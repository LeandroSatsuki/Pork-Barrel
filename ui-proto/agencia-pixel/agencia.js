(() => {
  'use strict';
  const $ = id => document.getElementById(id);
  const asset=path=>window.PBAsset?.[path]||path;
  const sectors = [
    ['claims','Contratos','Claims','Mesa do perito','Claims desk'],
    ['personnel','Pessoal','Personnel','Rosana · Recursos Humanos','Rhonda · Human Resources'],
    ['supply','Equipamentos','Equipment','Edna · Suprimentos','Edna · Supply'],
    ['goals','Metas','Targets','Max · Gestão de metas','Max · Performance'],
    ['relics','Acervo','Archives','Registro de salvados','Salvage records']
  ];
  const preview = {
    personnel:[['Equipe e carreira','Staff & career'],['Lábia','Negotiation'],['Folha','Payroll'],['Escritório','Office']],
    goals:[['Metas de equipe','Team targets'],['Esfregar manchas','Scrub stains'],['Guardar objetos','Stow objects'],['Pregar pregos','Drive nails']],
    relics:[['Relíquias recuperadas','Recovered relics'],['Cartola do Barão','Baron’s top hat']]
  };
  const prefs = {lang:'pt',volume:65,fov:80,sensitivity:.12,bob:true};
  try {
    const data=JSON.parse(localStorage.getItem('pb.sectors.ui')||'{}');
    if(data.lang==='en')prefs.lang='en';
    if(Number.isFinite(data.volume))prefs.volume=Math.max(0,Math.min(100,data.volume));
    if(Number.isFinite(data.fov))prefs.fov=Math.max(70,Math.min(100,data.fov));
    if(Number.isFinite(data.sensitivity))prefs.sensitivity=Math.max(.03,Math.min(.4,data.sensitivity));
    if(typeof data.bob==='boolean')prefs.bob=data.bob;
  } catch {}
  const save=()=>{try{localStorage.setItem('pb.sectors.ui',JSON.stringify(prefs));}catch{}};
  const t=(pt,en)=>prefs.lang==='en'?en:pt;
  let active='claims',origin,dialogType;
  function ico(name) {
    const img=document.createElement('img');
    img.src=asset('arte/'+name+'.png');img.alt='';img.className='icon';return img;
  }
  function elem(tag,cl,txt){const el=document.createElement(tag);if(cl)el.className=cl;if(txt)el.textContent=txt;return el;}
  function renderDesk(focus=false) {
    const tabs=$('tabs');tabs.replaceChildren();tabs.setAttribute('aria-label',t('Setores','Departments'));
    sectors.forEach(([id,pt,en],index)=>{
      const b=elem('button','tab');b.append(ico(id));b.id='tab-'+id;
      if(id==='supply'){
        b.setAttribute('aria-label',t(pt,en));
        b.append(elem('span','full-tab-name',t(pt,en)),elem('span','short-tab-name',t('Armário','Gear')));
      } else b.append(t(pt,en));
      b.setAttribute('role','tab');b.setAttribute('aria-controls','file');b.setAttribute('aria-selected',String(id===active));b.tabIndex=id===active?0:-1;
      b.onclick=()=>{active=id;renderDesk(true)};
      b.onkeydown=e=>{
        if(!['ArrowLeft','ArrowRight','Home','End'].includes(e.key))return;e.preventDefault();
        const n=sectors.length;
        active=sectors[e.key==='Home'?0:e.key==='End'?n-1:(index+(e.key==='ArrowRight'?1:-1)+n)%n][0];renderDesk(true);
      };tabs.append(b);
    });
    const s=sectors.find(r=>r[0]===active);
    $('file').setAttribute('aria-labelledby','tab-'+active);
    if(active==='claims')window.ClaimsDesk.render($('content'),{lang:prefs.lang});
    else if(active==='supply')window.ArmarioEdna.render($('content'),{lang:prefs.lang});
    else {
      const view=elem('div','department'),list=preview[active];
      const ledger=elem('div','department-register');
      ledger.append(ico(active),elem('span','clerk',t(s[3],s[4])),elem('h1','',t(...list[0])));
      const ul=elem('ul','register-rows');
      list.slice(1).forEach((entry,i)=>{
        const li=elem('li','');li.append(elem('span','file-no',String(i+1).padStart(2,'0')),t(...entry));ul.append(li);
      });
      ledger.append(ul);
      const wrap=elem('div','department-seal');
      const arms=elem('img');arms.src=asset('arte/brasao.png');arms.alt='';
      wrap.append(arms,elem('span','','Pork Barrel Assurance'));
      view.append(ledger,wrap);$('content').replaceChildren(view);
    }
    if(focus) $('tab-'+active).focus({preventScroll:true});
  }
  function openOffice(){active='claims';$('title').hidden=true;$('office').hidden=false;renderDesk(true);window.scrollTo(0,0);}
  function goTitle(){$('office').hidden=true;$('title').hidden=false;$('play').focus({preventScroll:true});window.scrollTo(0,0);}
  function localize(){
    document.documentElement.lang=t('pt-BR','en-US');
    document.querySelectorAll('[data-pt]').forEach(el=>el.textContent=t(el.dataset.pt,el.dataset.en));
    for(const [el,label] of [[$('back'),t('Voltar ao título','Back to title')],[document.querySelector('.gear'),t('Configurações','Settings')]]) {el.title=label;el.setAttribute('aria-label',label);}
    if(!$('office').hidden)renderDesk();
  }
  function dialogBody(){
    const host=$('dialogBody'),title=elem('h2','',dialogType==='settings'?t('Configurações','Settings'):t('Créditos','Credits'));title.id='modalTitle';$('modal').setAttribute('aria-labelledby','modalTitle');host.replaceChildren(title);
    if(dialogType==='settings'){
      const label=elem('label','option',t('Idioma','Language')),select=elem('select');for(const [v,n] of [['pt','Português'],['en','English']]) select.add(new Option(n,v));
      select.value=prefs.lang;select.onchange=()=>{prefs.lang=select.value;save();localize();dialogBody();host.querySelector('select').focus()};label.append(select);host.append(label);
      const volume=elem('label','option',t('Volume da prévia','Preview volume')),slider=elem('input');slider.type='range';slider.min=0;slider.max=100;slider.value=prefs.volume;
      slider.oninput=()=>{prefs.volume=Number(slider.value);save()};volume.append(slider);host.append(volume);
      const sample=elem('button','inkbutton',t('Testar som','Test sound'));sample.onclick=playSound;host.append(sample);
      const camera=elem('details','camera'),head=elem('summary','',t('Câmera · prévia','Camera · preview'));camera.append(head);
      for(const [key,labelText,min,max,step,suffix] of [
        ['fov',t('Campo de visão','Field of view'),70,100,1,'°'],
        ['sensitivity',t('Sensibilidade','Sensitivity'),.03,.4,.01,'']
      ]){
        const row=elem('label','option'),input=elem('input'),value=elem('output');
        input.type='range';input.min=min;input.max=max;input.step=step;input.value=prefs[key];
        const display=()=>{value.value=input.value+suffix;input.setAttribute('aria-valuetext',value.value)};display();
        input.oninput=()=>{prefs[key]=Number(input.value);display();save()};
        row.append(labelText,input,value);camera.append(row);
      }
      const bob=elem('label','option',t('Balanço ao caminhar','Head bob')),check=elem('input');check.type='checkbox';check.checked=prefs.bob;
      check.onchange=()=>{prefs.bob=check.checked;save()};bob.append(check);camera.append(bob);host.append(camera);
    }else host.append(elem('p','','Godot Engine · Pixelify Sans · Jersey 10 · Anton'),elem('p','credit',t('Tipografia sob licença SIL OFL 1.1.','Typefaces licensed under SIL OFL 1.1.')));
    const leave=elem('button','dialog-back',t('Voltar','Back'));leave.onclick=()=>$('modal').close();host.append(leave);
  }
  let audio;
  async function playSound(){try{const A=window.AudioContext||window.webkitAudioContext;if(!A||!prefs.volume)return;audio ||= new A();await audio.resume();const o=audio.createOscillator(),g=audio.createGain(),n=audio.currentTime;o.type='triangle';o.frequency.setValueAtTime(140,n);o.frequency.exponentialRampToValueAtTime(45,n+.08);g.gain.setValueAtTime(prefs.volume/310,n);g.gain.exponentialRampToValueAtTime(.001,n+.09);o.connect(g).connect(audio.destination);o.start();o.stop(n+.1);o.onended=()=>{o.disconnect();g.disconnect()};}catch{}}
  function modal(type,from){dialogType=type;origin=from;dialogBody();$('modal').showModal();}
  $('modal').addEventListener('close',()=>origin?.focus());
  document.querySelectorAll('[data-settings]').forEach(b=>b.onclick=()=>modal('settings',b));
  document.querySelector('[data-credits]').onclick=e=>modal('credits',e.currentTarget);
  $('play').onclick=()=>{playSound();openOffice()};$('back').onclick=goTitle;
  document.addEventListener('keydown',e=>{if(e.key==='Escape'&&!$('modal').open&&!$('office').hidden){goTitle();}});
  $('title').addEventListener('keydown',e=>{
    const buttons=[...$('title').querySelectorAll('button')],index=buttons.indexOf(document.activeElement);
    if(!['ArrowLeft','ArrowRight','ArrowUp','ArrowDown'].includes(e.key))return;
    e.preventDefault();const shift=['ArrowLeft','ArrowUp'].includes(e.key)?-1:1;
    buttons[(Math.max(0,index)+buttons.length+shift)%buttons.length].focus();
  });
  localize();$('play').focus({preventScroll:true});
})();
