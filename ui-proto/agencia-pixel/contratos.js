(() => {
  const dossiers=window.Apolices;
  const asset=path=>window.PBAsset?.[path]||path;
  const state={index:0,photo:0,signed:new Set()};
  function element(tag,style,text) {
    const el=document.createElement(tag);if(style)el.className=style;if(text!==undefined)el.textContent=text;return el;
  }
  function button(style,label,click){const b=element('button',style,label);b.type='button';b.onclick=click;return b}
  function image(src,alt,style){const i=element('img',style);if(src)i.src=asset(src);i.alt=alt;return i}
  function render(host,{lang}){
    const en=lang==='en',i=en?1:0,t=(pt,us)=>en?us:pt;
    const doc=dossiers[state.index], signed=state.signed.has(doc.id);
    const layout=element('div','worktop'),drawer=element('aside','drawer');
    const archive=element('div','inbox');const nameplate=element('header','drawer-heading');
    nameplate.append(element('span','',t('Correspondência','Incoming mail')),element('span','number',String(dossiers.length).padStart(2,'0')));
    const list=element('div','files');list.setAttribute('role','group');list.setAttribute('aria-label',t('Chamados','Claims'));
    const choose=idx=>{
      state.index=idx;state.photo=0;render(host,{lang});
      host.querySelector('.docket[aria-pressed=true]').focus({preventScroll:true});
    };
    dossiers.forEach((entry,n)=>{
      const entryButton=button('docket','',()=>choose(n));
      entryButton.dataset.id=entry.id;entryButton.setAttribute('aria-pressed',String(n===state.index));
      entryButton.append(element('span','file-no',String(n+1).padStart(2,'0')),element('strong','',entry.place[i]),element('span','file-edge','▸'));
      entryButton.onkeydown=e=>{
        const k=e.key;
        if(!['ArrowUp','ArrowDown','ArrowLeft','ArrowRight','Home','End'].includes(k))return;
        e.preventDefault();
        const step=(k==='ArrowDown'||k==='ArrowRight')?1:-1;
        choose(k==='Home'?0:k==='End'?dossiers.length-1:(n+step+dossiers.length)%dossiers.length);
      };
      list.append(entryButton);
    });archive.append(nameplate,list);
    const evidence=element('figure','photo-mount');const photo=image('','', 'site-photo');
    const cap=element('figcaption','caption');const change=step=>{state.photo=(state.photo+step+2)%2;paintPhoto()};
    const previous=button('photo-arrow','‹',()=>change(-1)),next=button('photo-arrow','›',()=>change(1));
    previous.setAttribute('aria-label',t('Fotografia anterior','Previous photograph'));next.setAttribute('aria-label',t('Próxima fotografia','Next photograph'));
    const caption=element('span','caption-copy');caption.setAttribute('aria-live','polite');
    function paintPhoto(){
      const desc=doc.captions?.[state.photo]?.[i]||doc.place[i];
      photo.src=asset('arte/'+doc.id+'-'+(state.photo+1)+'.webp');photo.alt=desc;
      caption.replaceChildren(element('strong','',desc),element('small','',t('Anexo ','Exhibit ')+(state.photo+1)+' / 2'));
    }
    paintPhoto();cap.append(previous,caption,next);evidence.append(photo,cap);drawer.append(archive,evidence);
    const scroll=element('article','parchment'),body=element('div','paper-body');scroll.setAttribute('aria-label',t('Contrato de vistoria','Inspection agreement'));
    const letterhead=element('header','letterhead');letterhead.append(image('arte/brasao.png',t('Brasão da Pork Barrel Assurance','Pork Barrel Assurance coat of arms'),'paper-crest'));
    const firm=element('div','firm');firm.append(element('span','','PORK BARREL ASSURANCE'),element('small','',t('Divisão de regulação de sinistros','Claims adjustment division')));letterhead.append(firm);
    const folio=element('span','folio','PB / '+String(state.index+1).padStart(3,'0'));letterhead.append(folio);
    const heading=element('h1','contract-title',t('Contrato de vistoria','Inspection agreement'));
    const subject=element('p','subject',doc.place[i]+'  ·  '+doc.incident[i]);
    const parties=element('p','parties');parties.append(t('Por este instrumento, a Pork Barrel Assurance designa o perito signatário para apurar o pedido de ','Pork Barrel Assurance hereby appoints the undersigned adjuster to investigate the claim filed by '),element('b','',doc.insured[i]),'.');
    const clause=(number,label,text)=>{const sec=element('section','clause');const h=element('h2','');h.append(element('span','section-no',number),label);sec.append(h,element('p','',text));return sec};
    const facts=clause('I',t('Relato do sinistro','Statement of loss'),doc.story[i]);
    const terms=clause('II',t('Mandato do perito','Adjuster’s mandate'),doc.scope[i]);
    const amount=new Intl.NumberFormat(en?'en-US':'pt-BR').format(doc.amount);
    const [minutes,seconds]=doc.time.split(':');
    const duration=minutes+' min '+seconds+t(' s',' sec');
    const conditions=element('p','conditions');conditions.append(t('A Companhia submete o pedido de ','The Company refers this claim for '),element('b','',amount+t(' coroas',' crowns')),t(' ao fiscal. O perito dispõe de ',' to the inspector. The adjuster has '),element('b','',duration),t(' para a diligência.',' to complete the inspection.'));
    if(doc.risky)conditions.append(' ',element('b','risk',t('Risco agravado.','Elevated risk.')));
    const subscribe=element('footer','subscribe');const autograph=element('div','autograph');
    if(signed){autograph.append(image('arte/selo.png',t('Selo da companhia','Company seal'),'imprint'),image('arte/rubrica.png',t('Rubrica','Signature'),'signature'));}
    autograph.append(element('small','',t('Pelo perito designado','For the assigned adjuster')));
    const sign=button('sign',signed?t('Reabrir prévia','Reopen preview'):t('Assinar contrato','Sign agreement'),()=>{
      if(signed)state.signed.delete(doc.id);else state.signed.add(doc.id);
      render(host,{lang});host.querySelector('.sign').focus({preventScroll:true});
    });
    sign.setAttribute('aria-label',signed?t('Reabrir prévia','Reopen preview'):t('Assinar contrato de vistoria','Sign inspection agreement'));
    const stamp=element('div','seal-action');if(signed){const receipt=element('small','signed-state',t('Assinado · prévia','Signed · preview'));receipt.setAttribute('role','status');stamp.append(receipt)}
    stamp.append(sign);subscribe.append(autograph,stamp);
    body.append(letterhead,heading,subject,parties,facts,terms,conditions,subscribe);scroll.append(body);layout.append(drawer,scroll);host.replaceChildren(layout);
    const selected=list.children[state.index].getBoundingClientRect(),track=list.getBoundingClientRect();
    list.scrollLeft+=Math.min(0,selected.left-track.left)+Math.max(0,selected.right-track.right);
    list.scrollTop+=Math.min(0,selected.top-track.top)+Math.max(0,selected.bottom-track.bottom);
  }
  window.ClaimsDesk={render};
})();
