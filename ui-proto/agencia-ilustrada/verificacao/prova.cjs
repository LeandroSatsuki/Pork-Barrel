const { chromium } = require('E:/Laboratory Game/tools/asset-kit/node_modules/playwright');
const assert = require('node:assert/strict');
const path = require('node:path');
async function main(){
 const browser=await chromium.launch({channel:'chrome',headless:true});
 const p=await browser.newPage({viewport:{width:1360,height:768}}), issues=[];
 p.on('pageerror',e=>issues.push(e.message));
 p.on('response',r=>{if(r.status()>=400&&!r.url().endsWith('/favicon.ico'))issues.push(r.status()+' '+r.url())});
 const snap=async name=>{await p.evaluate(async()=>{await document.fonts.ready;await Promise.all([...document.images].filter(i=>i.getClientRects().length).map(i=>i.decode().catch(()=>{})))}); await p.screenshot({path:path.join(__dirname,'q-'+name+'.jpg'),quality:87});};
 await p.goto(process.argv[2]||'http://127.0.0.1:8157/agencia-ilustrada/');
 await snap('capa'); await p.click('#play'); await snap('entrada');
 const portraits=new Set(); let n=0;
 for(const id of ['claims','personnel','supply','goals','relics']){
   await p.click('#tab-'+id); portraits.add(await p.locator('#portrait').getAttribute('src'));
   if(id==='supply'){await p.click('[data-tool="4"]');await p.click('[data-level="2"]'); assert.match(await p.locator('.pb-effect').textContent(),/4×/);}
   if(id==='relics')await p.click('.pb-record-toggle');
   if(id==='goals'){for(const k of [0,1,2]) await p.click('[data-goal="'+k+'"]');assert.equal(await p.locator('.pb-count').textContent(),'3 / 3');}
   if(id==='personnel'){await p.click('[data-course="0-5"]');assert.match(await p.locator('.pb-course').textContent(),/Contrato Duplo/);}
   if(id!=='claims')await snap(id);
 }
 assert.equal(portraits.size,5);await p.click('#tab-claims');
 for(const id of ['forja','porto','mansao','moinho','torre']){
   await p.click('[data-id="'+id+'"]'); const pics=[];for(let i=0;i<2;i++){
     pics.push(await p.locator('.photo').evaluate(async a=>{await a.decode();return [a.naturalWidth,a.naturalHeight,a.src]}));
     await p.locator('.exhibit button').last().click();
   }
   assert.deepEqual(pics.map(a=>a.slice(0,2)),[[480,270],[480,270]]);
   assert.notEqual(pics[0][2],pics[1][2]); n+=2;
   if(id==='forja'){
     await snap('contrato');
     const c=await p.addStyleTag({content:'#deedTitle,.index-back,.sign,.deed h3,#tabs,#room,#service,#agent{visibility:hidden!important}'});
     await snap('sem-titulos');await c.evaluate(e=>e.remove());
     await p.click('.sign');assert.equal(await p.locator('.rubric').count(),1);
   }
   await p.keyboard.press('Escape');assert.equal(await p.locator(':focus').getAttribute('data-id'),id);
 }
 await p.click('[data-id="forja"]');assert.equal(await p.locator('.rubric').count(),1);
 await p.click('.gear');await p.selectOption('#modal select','en');await p.click('.dialog-back');
 assert.match(await p.locator('#deedTitle').textContent(),/Letter of appointment/);
 await p.setViewportSize({width:390,height:844});await snap('estreito');console.log('mobile',await p.evaluate(()=>({
   largura:document.documentElement.scrollWidth,janela:innerWidth,larguraAbas:document.querySelector('#tabs').getBoundingClientRect().width,
   ultimoBotao:document.querySelector('#tab-relics').getBoundingClientRect().right
 })));
 await p.click('#tab-supply');await p.locator('[data-tool="0"]').focus();await p.keyboard.press('End');
 console.log('item visível',await p.locator('[data-tool="4"]').evaluate(b=>{const r=b.getBoundingClientRect();return [r.left,r.right,innerWidth]}));
 console.log('fontes',await p.evaluate(()=>document.fonts.status));assert.deepEqual(issues,[]);
 console.log(portraits.size+' retratos, '+n+' fotos verificadas; estados e cliques OK.');await browser.close();
}
main().catch(e=>{console.error(e);process.exit(1)});
