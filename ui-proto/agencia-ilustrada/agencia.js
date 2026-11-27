(() => {
  'use strict';
  const $=id=>document.getElementById(id);
  const asset=path=>window.PBAsset?.[path]||path;
  const departments=[
    {id:'claims',tab:['Contratos','Claims'],room:['Sinistros','Claims office'],service:['Mesa de despacho','Dispatch desk'],clerk:['Atendente de sinistros','Claims clerk']},
    {id:'personnel',tab:['Pessoal','Personnel'],room:['Pessoal','Personnel'],service:['Registro de carreira','Career records'],clerk:['Rosana · Recursos Humanos','Rhonda · Human Resources']},
    {id:'supply',tab:['Equipamentos','Equipment'],room:['Suprimentos','Supply office'],service:['Balcão de retirada','Issue counter'],clerk:['Edna · Encarregada de suprimentos','Edna · Supply officer']},
    {id:'goals',tab:['Metas','Targets'],room:['Metas','Performance'],service:['Gestão de equipe','Team management'],clerk:['Max · Líder de equipe','Max · Team coach']},
    {id:'relics',tab:['Acervo','Archives'],room:['Acervo','Archives'],service:['Guarda de salvados','Salvage custody'],clerk:['Responsável pelo arquivo','Records custodian']}
  ];
  const defaults={lang:'pt',volume:65,fov:80,sensitivity:.12,bob:true};
  let prefs={...defaults};
  try{prefs={...defaults,...JSON.parse(localStorage.getItem('pb.sectors.ui')||'{}')}}catch{}
  const save=()=>{try{localStorage.setItem('pb.sectors.ui',JSON.stringify(prefs))}catch{}};
  const t=(pt,en)=>prefs.lang==='en'?en:pt;
  let active='claims',caseIndex=null,remember=0,photo=0,origin,dialogType;
  const signed=new Set();
  function elem(tag,cls,txt){const node=document.createElement(tag);if(cls)node.className=cls;if(txt!==undefined)node.textContent=txt;return node}
  const number=i=>String(i+1).padStart(3,'0');
  const path=name=>asset('arte/'+name);
  function showIndex(focus=false){
    caseIndex=null;renderDesk();if(focus)$('station').querySelectorAll('.case')[remember].focus();
  }
  function openDossier(n){
    caseIndex=n;remember=n;photo=0;renderDesk();$('deedTitle').focus({preventScroll:true});
    if(matchMedia('(max-width:740px)').matches)$('station').scrollIntoView({block:'start'});
  }
  function dossierIndex(host){
    host.innerHTML='<div class="binder"><header class="binder-name"><span class="smallprint">'+t('Divisão de regulação','Claims adjustment division')+'</span><h2>'+t('Correspondência','Incoming claims')+'</h2></header><div class="case-stack"></div></div>';
    const stack=host.querySelector('.case-stack');
    window.Apolices.forEach((d,n)=>{
      const b=elem('button','case');b.dataset.id=d.id;
      b.innerHTML='<span class="file-code">PB<br>'+number(n)+'</span><span class="case-type"><strong>'+t(...d.place)+'</strong><small>'+t(...d.incident)+'</small></span><span class="file-turn" aria-hidden="true">›</span>';
      b.setAttribute('aria-label',t('Abrir contrato · ','Open agreement · ')+t(...d.place));
      b.onclick=()=>openDossier(n);
      b.onkeydown=e=>moveIn(e,stack.children,n,['ArrowUp','ArrowDown']);
      stack.append(b);
    });
  }
  function moveIn(e,buttons,index,arrows){
    if(![...arrows,'Home','End'].includes(e.key))return;
    e.preventDefault();const count=buttons.length;
    const next=e.key==='Home'?0:e.key==='End'?count-1:(index+(e.key===arrows[0]?-1:1)+count)%count;
    buttons[next].focus();
  }
  function paintEvidence(d){
    const host=$('evidence');
    host.innerHTML='<figure class="exhibit"><img class="photo" alt=""><figcaption><button type="button">‹</button><div><span class="smallprint"></span><b></b></div><button type="button">›</button></figcaption></figure>';
    const img=host.querySelector('.photo'),buttons=host.querySelectorAll('button');
    const paint=()=>{const caption=t(...d.captions[photo]);img.src=path(d.id+'-'+(photo+1)+'.webp');img.alt=caption;
      host.querySelector('figcaption b').textContent=caption;host.querySelector('.smallprint').textContent=t('Anexo ','Exhibit ')+(photo+1)+' / 2';};
    buttons.forEach((b,n)=>{b.setAttribute('aria-label',n?t('Foto seguinte','Next photograph'):t('Foto anterior','Previous photograph'));b.onclick=()=>{photo=1-photo;paint()}});
    paint();
  }
  function deed(host,d,n){
    const amount=new Intl.NumberFormat(t('pt-BR','en-US')).format(d.amount);
    const [m,s]=d.time.split(':'),duration=m+' min '+s+' s';
    const isSigned=signed.has(d.id);
    host.innerHTML='<div class="deed-wrap"><button class="index-back">‹ '+t('Correspondência','Incoming claims')+'</button><article class="deed">'+
      '<span class="sealprint"><img src="'+path('selo.png')+'" alt=""></span><header class="deed-head"><b>Pork Barrel Assurance</b><span>PB · '+number(n)+'</span></header>'+
      '<h2 id="deedTitle" tabindex="-1">'+t('Instrumento de mandato','Letter of appointment')+'</h2>'+
      '<p class="reference">'+t('Regulação de sinistro','Loss adjustment')+' &nbsp;·&nbsp; '+t(...d.place)+'</p>'+
      '<p class="grant">'+t('A Pork Barrel Assurance, na qualidade de mandante, nomeia o perito abaixo assinado para representá-la na apuração do pedido de ','Pork Barrel Assurance, as principal, appoints the undersigned adjuster to act on its behalf in examining the claim filed by ')+
      '<b>'+t(...d.insured)+'</b>.</p>'+
      '<section><h3>§ 1 &nbsp;'+t('Objeto do mandato','Subject of the mandate')+'</h3><p>'+t(...d.story)+'</p></section>'+
      '<section><h3>§ 2 &nbsp;'+t('Diligência e liquidação','Duties and settlement')+'</h3><p>'+t(...d.scope)+' '+
      t('O prazo será de ','The time allowed is ')+duration+t('. O fiscal apurará o valor devido sobre o pedido de ','. The inspector shall assess the amount payable on the claim of ')+amount+t(' coroas.',' crowns.')+'</p></section>'+
      (d.risky?'<p class="risk">'+t('Averbação · risco agravado','Endorsement · elevated risk')+'</p>':'')+
      '<footer class="execution"><div><img class="agency-seal" alt="" src="'+path('selo.png')+'"><small>'+t('Pela companhia','For the company')+'</small></div><div>'+
      (isSigned?'<img class="rubric" alt="'+t('Rubrica do perito','Adjuster signature')+'" src="'+path('rubrica.png')+'">':'')+
      '<small>'+t('Perito mandatário','Appointed adjuster')+'</small></div></footer>'+
      '<div class="deed-foot"><small>'+t('Via da companhia','Company counterpart')+'</small><button class="sign">'+(isSigned?t('Retirar assinatura da prévia','Withdraw preview signature'):t('Assinar mandato','Sign appointment'))+'</button></div></article></div>';
    host.querySelector('.index-back').onclick=()=>showIndex(true);
    host.querySelector('.sign').onclick=()=>{if(isSigned)signed.delete(d.id);else signed.add(d.id);deed(host,d,n);host.querySelector('.sign').focus({preventScroll:true})};
    paintEvidence(d);
  }
  function renderDesk(focus=false){
    const d=departments.find(v=>v.id===active);
    const tabset=$('tabs');tabset.replaceChildren();tabset.setAttribute('aria-label',t('Setores da agência','Office departments'));
    departments.forEach((department,index)=>{
      const b=elem('button','tab',t(...department.tab));b.id='tab-'+department.id;b.setAttribute('role','tab');
      b.setAttribute('aria-selected',department.id===active);b.setAttribute('aria-controls','workspace');b.tabIndex=department.id===active?0:-1;
      b.onclick=()=>{active=department.id;renderDesk(true)};
      b.onkeydown=e=>{if(!['ArrowRight','ArrowLeft','Home','End'].includes(e.key))return;e.preventDefault();
        active=departments[e.key==='Home'?0:e.key==='End'?4:(index+(e.key==='ArrowRight'?1:-1)+5)%5].id;renderDesk(true)};
      tabset.append(b);
    });
    $('office').dataset.department=active;$('workspace').setAttribute('aria-labelledby','tab-'+active);
    $('service').textContent=t(...d.service);$('room').textContent=t(...d.room);$('agent').textContent=t(...d.clerk);
    $('portrait').src=path('chefe-'+active+'.webp');$('portrait').alt=t('Retrato de plantão · ','Staff portrait · ')+t(...d.clerk);
    $('evidence').replaceChildren();$('station').replaceChildren();
    $('office').classList.toggle('reading',active==='claims'&&caseIndex!==null);
    if(active==='claims'){if(caseIndex===null)dossierIndex($('station'));else deed($('station'),window.Apolices[caseIndex],caseIndex)}
    else window.Sectores.render($('station'),active,prefs.lang);
    if(focus)$('tab-'+active).focus({preventScroll:true});
  }
  function openOffice(){active='claims';$('title').hidden=true;$('office').hidden=false;renderDesk(true);window.scrollTo(0,0)}
  function goTitle(){$('office').hidden=true;$('title').hidden=false;$('play').focus({preventScroll:true});window.scrollTo(0,0)}
  function localize(){
    document.documentElement.lang=t('pt-BR','en-US');
    document.querySelectorAll('[data-pt]').forEach(el=>el.textContent=t(el.dataset.pt,el.dataset.en));
    document.querySelector('.gear').setAttribute('aria-label',t('Configurações','Settings'));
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
    }else host.append(elem('p','','Godot Engine · Barlow Condensed · Anton'),elem('p','credit',t('Tipografia sob licença SIL OFL 1.1.','Typefaces licensed under SIL OFL 1.1.')));
    const leave=elem('button','dialog-back',t('Voltar','Back'));leave.onclick=()=>$('modal').close();host.append(leave);
  }
  let audio;
  async function playSound(){try{const A=window.AudioContext||window.webkitAudioContext;if(!A||!prefs.volume)return;audio ||= new A();await audio.resume();const o=audio.createOscillator(),g=audio.createGain(),n=audio.currentTime;o.type='triangle';o.frequency.setValueAtTime(140,n);o.frequency.exponentialRampToValueAtTime(45,n+.08);g.gain.setValueAtTime(prefs.volume/310,n);g.gain.exponentialRampToValueAtTime(.001,n+.09);o.connect(g).connect(audio.destination);o.start();o.stop(n+.1);o.onended=()=>{o.disconnect();g.disconnect()};}catch{}}
  function modal(type,from){dialogType=type;origin=from;dialogBody();$('modal').showModal();}
  $('modal').addEventListener('close',()=>origin?.focus());
  document.querySelectorAll('[data-settings]').forEach(b=>b.onclick=()=>modal('settings',b));
  document.querySelector('[data-credits]').onclick=e=>modal('credits',e.currentTarget);
  $('play').onclick=()=>{playSound();openOffice()};$('back').onclick=goTitle;
  document.addEventListener('keydown',e=>{if(e.key==='Escape'&&!$('modal').open&&!$('office').hidden){if(active==='claims'&&caseIndex!==null)showIndex(true);else goTitle();}});
  $('title').addEventListener('keydown',e=>{
    const buttons=[...$('title').querySelectorAll('button')],index=buttons.indexOf(document.activeElement);
    if(!['ArrowLeft','ArrowRight','ArrowUp','ArrowDown'].includes(e.key))return;
    e.preventDefault();const shift=['ArrowLeft','ArrowUp'].includes(e.key)?-1:1;
    buttons[(Math.max(0,index)+buttons.length+shift)%buttons.length].focus();
  });
  localize();$('play').focus({preventScroll:true});
})();
