(() => {
  'use strict';
  const page = document.querySelector('#pagina');
  const host = document.querySelector('#miolo');
  const routes = [...document.querySelectorAll('[data-rota]')];
  const icons = {
    chamados: ['..xxxxxxx...','..x.....xx..','..x.....xxx.','..x.......x.','..x.xxx...x.','..x.......x.','..x.xxxxx.x.','..x.......x.','..x.xxx...x.','..x.......x.','..xxxxxxxxx.','............'],
    preparo: ['............','....xxxx....','...xx..xx...','...x....x...','.xxxxxxxxxx.','.x........x.','.xxxxxxxxxx.','.x...xx...x.','.x........x.','.xxxxxxxxxx.','............','............'],
    arvore: ['....xxxx....','....x..x....','....xxxx....','.....xx.....','..xxxxxxxx..','..x......x..','..x......x..','xxxxx..xxxxx','x...x..x...x','xxxxx..xxxxx','............','............'],
    metas: ['........xx..','.......xxx..','...xxxxxx...','..xx..xx.x..','.xx..xx..xx.','.x..xxx...x.','.x...xx...x.','.xx......xx.','..xx....xx..','...xxxxxx...','............','............'],
    arquivo: ['............','............','.xxxx.......','.x..xxx.....','.xxxxxxxxxx.','.x........x.','.x........x.','.x........x.','.x........x.','.xxxxxxxxxx.','............','............']
  };
  for (const canvas of document.querySelectorAll('[data-icone]')) {
    canvas.width = canvas.height = 12;
    const ctx = canvas.getContext('2d');
    ctx.fillStyle = canvas.closest('.chamado') ? '#fff0cc' : '#293e4b';
    icons[canvas.dataset.icone].forEach((row,y) => [...row].forEach((pixel,x) => {
      if (pixel === 'x') ctx.fillRect(x,y,1,1);
    }));
  }
  function refresh() {
    const {horas,economias,semana,dia,cota,total} = window.PBDestinos.resumo();
    const format = new Intl.NumberFormat('pt-BR');
    const show = (id,s) => document.getElementById(id).textContent = s;
    show('semana','Semana '+String(semana).padStart(2,'0'));
    show('dia',({1:'Segunda-feira',2:'Quarta-feira',3:'Sexta-feira'})[dia] || dia);
    show('cota',format.format(total)+' / '+format.format(cota));
    show('saldo',format.format(economias)+' coroas');
    show('horas',format.format(horas)+' h');
    document.querySelector('.regua i').style.width = Math.min(100,100*total/Math.max(1,cota))+'%';
  }
  let origin;
  function close() { page.close(); }
  routes.forEach(button => button.addEventListener('click', () => {
    origin = button;
    const id = button.dataset.rota;
    page.showModal();
    const section = ['config','creditos'].includes(id) ? window.PBPreferencias : window.PBDestinos;
    section.abrir(id,host,close);
    page.scrollTop = 0;
    if (!host.contains(document.activeElement)) host.querySelector('button:not(:disabled),select,input')?.focus();
  }));
  page.addEventListener('close',() => {
    delete host.pbVoltar;
    host.replaceChildren();
    refresh();
    origin?.focus({preventScroll:true});
  });
  page.addEventListener('cancel',event => {
    if (typeof host.pbVoltar === 'function') {
      event.preventDefault();
      host.pbVoltar();
    }
  });
  document.addEventListener('keydown',event => {
    if (page.open || !['ArrowDown','ArrowUp','ArrowLeft','ArrowRight','Home','End'].includes(event.key)) return;
    event.preventDefault();
    const next = ['ArrowDown','ArrowRight'].includes(event.key) ? 1 : -1;
    const index = event.key === 'Home' ? 0 : event.key === 'End' ? routes.length-1 :
      (Math.max(0,routes.indexOf(document.activeElement))+next+routes.length)%routes.length;
    routes[index].focus();
  });
  refresh();
  routes[0].focus({preventScroll:true});
})();
