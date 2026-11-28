const stage = document.querySelector('#stage');
const variants = document.querySelector('#variants');
const tabs = [...document.querySelectorAll('nav button')];
let state = 'pausa';
let pausePage = '';
let seconds = 84;
let holdTimer;
let day = '1';
let verdict = 'parcial';
let promoted = true;
let destination = '';
let volume = 70;
let target = 'livre';
const claims = {
  parcial: {mark:'PAGO PARCIAL', paid:400, commission:240, evidence:['Persiana rachada · parede da forja · 220', 'Lodo · junto à bigorna · 180']},
  negado: {mark:'NEGADO', paid:0, commission:280, evidence:[]},
  integral: {mark:'PAGO INTEGRAL', paid:2800, commission:0, evidence:['Manchas · oficina · 900', 'Danos · oficina · 1.200', 'Restos · depósito · 700']}
};
const clauses = [
  ['Seguro do Seguro','A prova esquecida mais cara fica fora do laudo.'],
  ['Fornalha Faminta','A fornalha puxa restos num raio de 1,5 m.'],
  ['Martelo Leve','A janela da martelada perfeita dobra.']
];
const time = () => Math.floor(seconds/60) + ':' + String(seconds%60).padStart(2,'0');
const num = n => n.toLocaleString('pt-BR');
const command = (title,id,primary=false) => '<button class="action '+(primary?'primary':'')+'" data-do="'+id+'">'+title+'</button>';
const letter = (label='SINISTRO #101') => '<div class="letter"><img src="../brasoes-da-firma/barao-pb.svg" alt=""><b>PORK BARREL ASSURANCE CO.</b><small>'+label+'</small></div>';
const folder = html => '<article class="folder"><span class="tab">A FORJA</span><div class="page"><i class="clip"></i>'+letter()+html+'</div></article>';
const book = (label,html) => '<article class="book"><div class="page">'+letter(label)+html+'</div></article>';
const row = (label,value,total=false) => '<div class="amount '+(total?'total':'')+'"><span>'+label+'</span><b>'+value+'</b></div>';
const sign = (label,id) => '<button class="sign" data-do="'+id+'"><img src="carimbo.svg" alt=""><span>'+label+'</span></button>';
function picker(label,id,items,value){
  return '<label>'+label+' <select id="'+id+'">'+items.map(([key,text])=>'<option value="'+key+'" '+(key===value?'selected':'')+'>'+text+'</option>').join('')+'</select></label>';
}
function show(next,focus=true){
  clearTimeout(holdTimer);
  state=next;
  stage.className=['clausula','semana','destino'].includes(state)?'documento':state;
  for(const tab of tabs) tab.setAttribute('aria-current',String(tab.dataset.state===state));
  variants.innerHTML='';
  if(state==='campo'){
    const exemplo = [['Manchas', 5, 10], ['Consertos', 5, 5], ['Restos', 6, 9], ['Guardar', 0, 4]];
    const linhas = exemplo.map(([nome, abertas, total]) => {
      const feitas = total - abertas;
      const percentual = Math.round(100 * feitas / total);
      return `<div class="pendencia ${abertas === 0 ? 'feita' : ''}"><b>${nome}</b><meter min="0" max="${total}" value="${feitas}" aria-label="${nome} concluído"></meter><span>${percentual}%</span></div>`;
    }).join('');
    stage.innerHTML=`<div class="hud"><section class="ficha-campo"><div class="cab-vistoria"><img src="../brasoes-da-firma/barao-pb.svg" alt=""><strong>Trabalho feito</strong></div>${linhas}<details><summary>16 em aberto <b>Detalhes</b></summary><div>A indenizar <b>400</b></div><div>Comissão <b>240</b></div></details></section><div class="prazo-central">Prazo<b class="watch">${time()}</b></div><i class="aim"></i><button class="bell" data-do="sino">Segure E · Encerrar vistoria</button><button class="pausekey" data-do="pausar">Esc · Pausa</button></div>`;
    stage.querySelector('.watch').classList.toggle('urgent',seconds<=30);
    variants.innerHTML=picker('Sob a mira','alvo',[['livre','Área livre'],['mancha','Mancha']],target);
    if(target==='mancha'){
      stage.classList.add('sobre-mancha');
      stage.querySelector('.aim').insertAdjacentHTML('afterend','<span class="contexto"><img src="../../../game/ui/sprites/esfregar16.png" alt="">Segure e mova · Esfregar</span>');
    }
  }else if(state==='pausa'){
    let content='';
    if(pausePage==='ajustes'){
      content='<h1>Ajustes</h1><label class="amount">Volume <input type="range" min="0" max="100" value="'+volume+'" id="volume"><output>'+volume+'%</output></label>'+command('Voltar à pausa','cancelar',true);
    }else if(pausePage){
      const restart=pausePage==='reiniciar';
      content='<h1>'+(restart?'Reiniciar contrato?':'Voltar ao título?')+'</h1><p class="sub">O trabalho de campo deste contrato será perdido.</p>'+command('Continuar na pausa','cancelar',true)+command(restart?'Reiniciar contrato':'Voltar ao título','confirmar');
    }else{
      content='<h1>Vistoria suspensa</h1>'+command('Retomar vistoria','retomar',true)+command('Ajustes','ajustes')+command('Reiniciar contrato','reiniciar')+command('Voltar ao título','titulo')+'<p class="mono rule">Tempo restante &nbsp; '+time()+'</p>';
    }
    stage.innerHTML=folder(content);
  }else if(state==='laudo'){
    const r=claims[verdict];
    stage.innerHTML=folder('<h1>Laudo de vistoria</h1>'+ (verdict==='parcial'?'<figure class="croqui"><i class="clip"></i><img src="persiana.svg" alt="Croqui de uma persiana rachada"><figcaption>PERÍCIA · PERSIANA</figcaption></figure>':'')+'<strong class="stamp">'+r.mark+'</strong>'+row('Pedido inicial','2.800')+row('Pago ao segurado',num(r.paid))+row('Sua comissão',num(r.commission)+' coroas',true)+'<p class="nota-cota">Comissão para a cota da semana.</p><details class="file"><summary>Conferir provas</summary>'+(r.evidence.length?r.evidence.map(e=>'<p>'+e+'</p>').join(''):'<p>Nenhuma prova remanescente.</p>')+'</details>'+sign('Protocolar laudo','protocolar'));
    variants.innerHTML=picker('Dia','dia',[['1','Primeiro'],['3','Terceiro']],day)+' '+picker('Laudo','veredito',[['parcial','Parcial'],['negado','Negado'],['integral','Integral']],verdict);
  }else if(state==='clausula'){
    stage.innerHTML=book('SEMANA 01','<h1>Aditivo de apólice</h1><p class="sub">Escolha uma cláusula para o restante da semana.</p><div class="entries">'+clauses.map(([title,desc],i)=>'<label class="option"><input type="radio" name="clausula" value="'+i+'" '+(!i?'checked':'')+'> '+title+'<span>'+desc+'</span></label>').join('')+'</div>'+sign('Aplicar cláusula','aplicar'));
  }else if(state==='semana'){
    stage.innerHTML=book('LIVRO-CAIXA · SEXTA','<p class="mono rule">Fechamento da semana 01</p><div class="acerto"><div><h1>'+(promoted?'Promovido':'Demitido')+'</h1><div class="ledger">'+row('Comissões da semana',promoted?'510':'380')+row('Cota','450')+'<div class="regua" title="Comissões em relação à cota"><i style="width:'+(promoted?'85':'63.33')+'%"></i></div><p class="legenda-cota">Traço da cota · 450 coroas</p></div></div><aside class="canhoto"><small>VIA DO PERITO</small><span>Para suas economias</span><b>'+(promoted?'510':'190')+'</b><em>coroas</em>'+(promoted?'':'<small class="metade">½ das comissões</small>')+'</aside></div><p class="sub">'+(promoted?'A próxima semana começa com uma nova cota.':'Recontratação na segunda-feira, como terceirizado.')+'</p>'+command('Voltar ao escritório','escritorio',true)+command('Consultar carreira no RH','carreira'));
    variants.innerHTML=picker('Resultado','resultado',[['sim','Promoção'],['nao','Demissão']],promoted?'sim':'nao');
  }else if(state==='destino'){
    stage.innerHTML=book('FIM DA PRÉVIA','<h1>'+destination+'</h1><p class="sub">O fluxo retorna a esta tela da agência.</p>'+command('Rever a vistoria','rever',true));
  }
  if(focus) (stage.querySelector('.primary, .sign, .pausekey')||stage.querySelector('button'))?.focus({preventScroll:true});
}
function navigate(next){
  pausePage='';
  if(next==='campo' && seconds<=0) seconds=84;
  show(next);
}
function finish(target){ destination=target;show('destino'); }
function stopBell(){clearTimeout(holdTimer);stage.querySelector('.bell')?.classList.remove('holding')}
function bell(){
  clearTimeout(holdTimer);
  if(state==='campo'){stage.querySelector('.bell').classList.add('holding');holdTimer=setTimeout(()=>{verdict='parcial';show('laudo')},600)}
}
tabs.forEach(t=>t.addEventListener('click',()=>navigate(t.dataset.state)));
stage.addEventListener('click',e=>{
  const a=e.target.closest('[data-do]')?.dataset.do;
  if(a==='retomar') navigate('campo');
  if(a==='pausar') navigate('pausa');
  if(['ajustes','reiniciar','titulo'].includes(a)){pausePage=a;show('pausa')}
  if(a==='cancelar'){const previous=pausePage;pausePage='';show('pausa');stage.querySelector('[data-do="'+previous+'"]')?.focus()}
  if(a==='confirmar'){if(pausePage==='reiniciar'){seconds=84;navigate('campo')}else finish('Menu de título')}
  if(a==='protocolar') show(day==='3'?'semana':'clausula');
  if(a==='aplicar'||a==='escritorio') finish('Escritório');
  if(a==='carreira') finish('Carreira no RH');
  if(a==='rever'){seconds=84;navigate('campo')}
});
stage.addEventListener('input',e=>{if(e.target.id==='volume'){volume=e.target.value;stage.querySelector('output').textContent=volume+'%'}});
variants.addEventListener('change',e=>{
  const {id,value}=e.target;
  if(id==='dia')day=value;
  if(id==='veredito')verdict=value;
  if(id==='resultado')promoted=value==='sim';
  if(id==='alvo')target=value;
  show(state,false);document.getElementById(id)?.focus();
});
document.addEventListener('keydown',e=>{
  if(e.repeat||e.target.closest('select'))return;
  if(e.key==='Escape'||e.key.toLowerCase()==='p'){
    if(state==='campo')navigate('pausa');
    else if(state==='pausa'&&pausePage)stage.querySelector('[data-do=cancelar]').click();
    else if(state==='pausa')navigate('campo');
  }
  if(state==='campo'&&(e.key.toLowerCase()==='e'||(e.key===' '&&e.target.closest('.bell')))){e.preventDefault();bell()}
  if(e.key==='F8'&&['laudo','clausula'].includes(state)){e.preventDefault();stage.querySelector('.sign').click()}
});
stage.addEventListener('pointerdown',e=>{if(e.target.closest('.bell'))bell()});
for(const event of ['pointerup','pointercancel','blur'])window.addEventListener(event,stopBell);
document.addEventListener('keyup',e=>{if(['e',' '].includes(e.key.toLowerCase()))stopBell()});
setInterval(()=>{
  if(state!=='campo'||document.hidden)return;
  seconds=Math.max(0,seconds-1);
  if(!seconds){verdict='parcial';show('laudo');return}
  const watch=stage.querySelector('.watch');watch.textContent=time();watch.classList.toggle('urgent',seconds<=30);
},1000);
show(location.hash === '#campo' ? 'campo' : 'pausa', false);
