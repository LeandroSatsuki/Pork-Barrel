/* Catálogo, plano e ofertas transcrevem jogo.gd, feel.gd e txt.gd.
   O protótipo mantém o expediente somente durante a consulta. */
(() => {
  'use strict';
  const equipment = [
    ['esfregao',['Esfregão','Mop'],['Limpa o piso atingido pelo sinistro.','Scrubs the floor after an incident.'],
      [['Largura de limpeza normal.','Standard cleaning width.'],['Faixa de limpeza 1,5× mais larga.','Cleans a 1.5× wider strip.'],['Faixa de limpeza 2× mais larga.','Cleans a 2× wider strip.']]],
    ['martelo',['Martelo','Hammer'],['Fixa as tábuas durante os reparos.','Secures boards during repairs.'],
      [['Um prego por martelada.','One nail per strike.'],['Uma martelada perfeita prega dois.','A perfect strike drives two nails.'],['Uma boa martelada também prega dois.','A good strike also drives two nails.']]],
    ['fole',['Fole','Bellows'],['Aviva o fogo que consome os objetos recolhidos.','Stokes the fire that consumes collected objects.'],
      [['Oito bombadas para queimar um objeto.','Eight pumps burn an item.'],['Seis bombadas por objeto.','Six pumps per item.'],['Quatro bombadas. Também funciona em tochas.','Four pumps. Also works at torches.']]],
    ['balde',['Balde','Bucket'],['Reúne restos para uma única viagem de descarte.','Collects scraps for a single disposal trip.'],
      [['Transporta três restos.','Carries three scraps.'],['Transporta quatro restos.','Carries four scraps.'],['Transporta cinco restos.','Carries five scraps.']]],
    ['carrinho',['Carrinho','Barrow'],['Transporta o salvado à velocidade normal de caminhada.','Moves salvage at normal walking speed.'],
      [['O salvado suporta o dobro do impacto.','Salvage withstands twice the impact.'],['O salvado suporta 3× o impacto.','Salvage withstands 3× the impact.'],['O salvado suporta 4× o impacto.','Salvage withstands 4× the impact.']]]
  ];
  const branches = [
    [['Lábia','Smooth Talk'],[
      [['Lupa do Corretor','Adjuster’s Magnifier'],9,['F destaca as provas restantes por 3 s. Recarga de 20 s.','Press F to highlight remaining evidence for 3 s. Recharges in 20 s.']],
      [['Culpar o Gato','Blame the Cat'],14,['No laudo, a prova restante mais cara fica por conta do gato.','The report blames the cat for the most expensive evidence left behind.']],
      [['Relógio de Bolso','Pocket Watch'],20,['Segure T para parar o relógio por 10 s, uma vez por contrato.','Hold T to stop the clock for 10 s, once per claim.']],
      [['Letra Miúda','Fine Print'],27,['Uma prova dourada vale o triplo.','One golden piece of evidence is worth triple.']],
      [['Carimbo de Ouro','Golden Stamp'],36,['Um laudo sem provas restantes dobra a comissão.','A report with no evidence remaining doubles the commission.']],
      [['Contrato Duplo','Double Claim'],50,['A mesa recebe um quarto chamado com acontecimento duplo.','The desk receives a fourth claim with a double incident.']]
    ]],
    [['Folha','Payroll'],[
      [['Comissão de 11%','11% Commission'],25,['A sua comissão passa a 11% por contrato.','Your commission rises to 11% per claim.']],
      [['Comissão de 12%','12% Commission'],45,['A sua comissão passa a 12% por contrato.','Your commission rises to 12% per claim.']]
    ]],
    [['Escritório','Office'],[
      [['Café do Escritório','Office Coffee'],7,['Os primeiros 20 s de cada contrato têm corrida acelerada.','Sprint faster for the first 20 s of each claim.']],
      [['Rato Faxineiro','Janitor Rat'],14,['O rato come os pequenos restos que encontra por perto.','The rat eats nearby scraps.']],
      [['Juninho Ajudante','Junior Helps'],20,['Juninho leva à fornalha o que você larga perto da porta.','Junior takes things dropped near the door to the furnace.']],
      [['Corvo Fofoqueiro','Gossip Crow'],27,['Nos últimos 30 s, um corvo pousa sobre as provas que restam.','In the last 30 s, a crow lands on the remaining evidence.']],
      [['Primo Marceneiro','Carpenter Cousin'],34,['Cada contrato começa com um dano já consertado.','Each claim begins with one repair already completed.']],
      [['Escritório com Lareira','Office Fireplace'],45,['A seleção semanal passa de três cláusulas para quatro.','Choose from four clauses each week instead of three.']]
    ]]
  ];
  // Cinco dentre as sete ofertas possíveis em uma semana.
  const goalOffers = [
    [['Esfregar manchas','Scrub stains'],500,200],
    [['Jogar restos fora','Dump scraps'],300,240],
    [['Pregar pregos','Drive nails'],1000,200],
    [['Guardar objetos','Put things away'],300,180],
    [['Queimar provas','Burn evidence'],100,200]
  ];
  const state = {tool:0,level:0,branch:0,course:0,goals:new Set(),swapUsed:false,record:false};

  function el(tag,cls,text) {
    const node=document.createElement(tag);
    if (cls) node.className=cls;
    if (text!==undefined) node.textContent=text;
    return node;
  }
  function img(id) {
    const path='arte/'+id+'.webp', image=el('img');
    image.src=window.PBAsset?.[path]||path;
    image.alt='';
    return image;
  }
  function group(cls,label) {
    const out=el('div',cls);
    out.setAttribute('role','group');
    out.setAttribute('aria-label',label);
    return out;
  }
  function choice(label,selected,action,cls='') {
    const out=el('button',cls,label);
    out.type='button';
    out.setAttribute('aria-pressed',String(selected));
    out.onclick=()=>action(out);
    return out;
  }
  function keyboardStrip(container) {
    container.addEventListener('keydown',event=>{
      if(!['ArrowLeft','ArrowRight','Home','End'].includes(event.key))return;
      const siblings=[...container.children].filter(x=>x.tagName==='BUTTON');
      const i=siblings.indexOf(event.target);
      if(i<0)return;
      event.preventDefault();
      const last=siblings.length-1;
      const next=event.key==='Home'?0:event.key==='End'?last:(i+(event.key==='ArrowRight'?1:-1)+siblings.length)%siblings.length;
      siblings[next].click();
    });
  }
  function render(host,id,lang) {
    const L=lang==='en'?1:0, t=(a,b)=>L?b:a;
    const num=n=>n.toLocaleString(L?'en-US':'pt-BR');
    const panel=el('section','pb-work pb-'+id);
    host.replaceChildren(panel);
    function refresh(selector) {render(host,id,lang);host.querySelector(selector)?.focus({preventScroll:true});}

    if (id==='supply') {
      const tool=equipment[state.tool], book=el('div','pb-catalog'), left=el('div','pb-plate'), right=el('div','pb-catalog-copy');
      const folio=String(state.tool+1).padStart(2,'0'), ix=el('div','pb-folio');
      ix.append(el('span','pb-kicker',t('Prancha','Plate')),el('strong','',folio));
      left.append(ix,img(tool[0]),el('span','pb-plate-sign','Edna'));
      right.append(el('div','pb-kicker',t('Catálogo de suprimentos','Supply catalogue')),el('h2','',tool[1][L]),el('p','pb-lead',tool[2][L]),
        el('p','pb-class',state.tool<3?t('Kit de campo · uso permanente','Field kit · always carried'):t('Maleta · equipamento opcional','Field case · optional equipment')));
      const levels=group('pb-levels',t('Nível da ferramenta','Equipment level'));
      tool[3].forEach((_,i)=>{
        const btn=choice([t('Base','Base'),'I','II'][i],i===state.level,()=>{state.level=i;refresh('[data-level="'+i+'"]')});
        btn.dataset.level=i;btn.setAttribute('aria-label',i?t('Nível ','Level ')+i:t('Nível base','Base level'));levels.append(btn);
      });
      keyboardStrip(levels);
      right.append(el('span','pb-kicker',t('Aprimoramentos','Upgrades')),levels,el('p','pb-effect',tool[3][state.level][L]));
      const tabs=group('pb-object-index',t('Índice de equipamentos','Equipment index'));
      equipment.forEach((item,i)=>{
        const b=choice(item[1][L],i===state.tool,()=>{state.tool=i;state.level=0;refresh('[data-tool="'+i+'"]')});
        b.dataset.tool=i;tabs.append(b);
      });
      keyboardStrip(tabs);
      book.append(left,right);panel.append(book,tabs);
    }
    if(id==='personnel') {
      const plan=el('div','pb-plan');
      plan.append(el('div','pb-kicker',t('Recursos Humanos','Human Resources')),el('h2','',t('Plano de carreira','Career plan')));
      const tree=el('div','pb-tree');
      branches.forEach(([title,courses],r)=>{
        const lane=el('div','pb-branch'),rail=group('pb-nodes',title[L]);
        lane.append(el('h3','',title[L]));
        courses.forEach(([name],i)=>{
          const b=choice(String(i+1),r===state.branch&&i===state.course,()=>{state.branch=r;state.course=i;refresh('[data-course="'+r+'-'+i+'"]')},'pb-node');
          b.dataset.course=r+'-'+i;b.title=name[L];b.setAttribute('aria-label',title[L]+', '+name[L]);rail.append(b);
        });
        keyboardStrip(rail); lane.append(rail);tree.append(lane);
      });
      const course=branches[state.branch][1][state.course], sheet=el('div','pb-course');
      const cap=el('header','');
      cap.append(el('strong','',course[0][L]),el('span','pb-hours',course[1]+' h'));
      const prev=state.course?branches[state.branch][1][state.course-1][0][L]:t('Entrada livre','Open entry');
      sheet.append(cap,el('p','',course[2][L]),el('small','',state.course?t('Requer · ','Requires · ')+prev:prev));
      plan.append(tree,sheet);panel.append(plan);
    }
    if(id==='goals') {
      const clock=el('div','pb-clock');
      const head=el('header','pb-clock-head'),commit=el('span','pb-count',state.goals.size+' / 3');
      head.append(el('div','pb-kicker',t('Registro semanal','Weekly register')),el('h2','',t('Cartão de metas','Target card')),commit);
      const body=el('div','pb-punches');
      goalOffers.forEach(([name,goal,hours],i)=>{
        const row=el('div','pb-punch'),words=el('div','pb-duty'),on=state.goals.has(i),locked=on?state.swapUsed:state.goals.size>=3;
        words.append(el('strong','',name[L]),el('small','',t('Alvo ','Target ')+num(goal)+' · '+num(hours)+t(' h ao completar',' h at target')));
        const btn=choice(on?'✓':'+',on,()=>{
          if(locked)return;
          if(on){state.goals.delete(i);state.swapUsed=true;}else state.goals.add(i);
          refresh('[data-goal="'+i+'"]');
        },'pb-punch-key');
        btn.dataset.goal=i;
        const action=on?(state.swapUsed?t('Troca utilizada','Swap used'):t('Retirar meta','Drop target')):(locked?t('Três metas ativas','Three active targets'):t('Assumir meta','Take target'));
        btn.setAttribute('aria-label',name[L]+' · '+action);btn.title=action;btn.setAttribute('aria-disabled',String(locked));
        row.append(el('span','pb-peg',''),words,btn);body.append(row);
      });
      const note=el('footer','pb-clock-note');
      note.append(el('span','',t('Horas pagas por etapa.','Hours paid in installments.')),el('strong','',state.swapUsed?t('Troca semanal utilizada','Weekly swap used'):t('1 troca semanal','1 weekly swap')));
      clock.append(head,body,note);panel.append(clock);
    }
    if(id==='relics') {
      const exhibit=el('div','pb-exhibit'),glass=el('figure','pb-vitrine');
      glass.append(img('cartola'),el('figcaption','',t('Cartola · GGG','Top hat · XXL')));
      const label=el('div','pb-museum-label');
      label.append(el('span','pb-kicker',t('Acervo de salvados','Salvage collection')),el('h2','',t('Cartola','Top hat')));
      const recordButton=choice(state.record?t('Recolher ficha','Close record'):t('Consultar ficha','Read record'),state.record,()=>{
        state.record=!state.record;refresh('.pb-record-toggle');
      },'pb-record-toggle');
      recordButton.removeAttribute('aria-pressed');recordButton.setAttribute('aria-expanded',String(state.record));
      label.append(recordButton);
      if(state.record){
        const record=el('dl','pb-record');
        [[t('Objeto','Object'),t('Cartola de copa alta','High-crowned top hat')],[t('Tamanho','Size'),t('GGG','XXL')],[t('Pessoa associada','Associated person'),t('Barão Hogsworth','Baron Hogsworth')]].forEach(([k,v])=>record.append(el('dt','',k),el('dd','',v)));
        label.append(record);
      }
      exhibit.append(glass,label);panel.append(exhibit);
    }
  }
  window.Sectores={render};
})();
