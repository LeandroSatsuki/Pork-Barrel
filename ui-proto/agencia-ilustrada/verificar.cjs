const assert=require('node:assert/strict');
const path=require('node:path');
const {chromium}=require(path.resolve(__dirname,'../../../../tools/asset-kit/node_modules/playwright'));
const url=process.argv[2]||'http://127.0.0.1:8157/agencia-ilustrada/';
const captures=process.argv.includes('--capturar');
async function run(){
  const browser=await chromium.launch({channel:'chrome',headless:true});
  try{
    const p=await browser.newPage({viewport:{width:1360,height:768}});
    const errors=[];
    p.on('pageerror',e=>errors.push(e.message));p.on('response',r=>{if(r.status()>=400)errors.push(r.url())});
    async function picture(name){
      await p.evaluate(async()=>{await document.fonts.ready;await Promise.all([...document.querySelectorAll('img')].filter(i=>i.offsetWidth&&i.getAttribute('src')).map(i=>i.decode()))});
      if(captures)await p.screenshot({path:path.join(__dirname,'verificacao',name+'.jpg'),quality:86});
    }
    await p.goto(url);await picture('capa');await p.click('#play');await picture('escritorio');
    for(const [n,id] of ['forja','porto','mansao','moinho','torre'].entries()){
      await p.click('[data-id='+id+']');
      const photo=p.locator('.photo');const alt=await photo.getAttribute('alt');await photo.evaluate(i=>i.decode());
      assert.equal(await photo.evaluate(i=>i.naturalWidth),480);if(!n)await picture('mandato');
      await p.locator('.exhibit button').last().click();await photo.evaluate(i=>i.decode());assert.notEqual(await photo.getAttribute('alt'),alt);
      await p.click('.sign');assert.equal(await p.locator('.rubric').count(),1);
      await p.keyboard.press('Escape');assert.equal(await p.locator(':focus').getAttribute('data-id'),id);
    }
    await p.click('#tab-supply');await p.click('[data-tool="4"]');await picture('edna');
    await p.click('#tab-personnel');assert.equal(await p.locator('[data-course]').count(),14);await picture('pessoal');
    await p.click('#tab-goals');assert.equal(await p.locator('[data-goal]').count(),5);await picture('metas');
    await p.click('#tab-relics');await p.click('.pb-record-toggle');await picture('acervo');
    await p.click('.gear');await p.selectOption('select','en');await p.click('.dialog-back');
    await p.click('#tab-claims');await p.click('[data-id=forja]');assert.equal(await p.locator('#deedTitle').innerText(),'Letter of appointment');
    assert.equal(await p.locator('.rubric').count(),1);await p.click('.sign');assert.equal(await p.locator('.rubric').count(),0);
    for(const width of [320,390,768,1360,2560]){
      await p.setViewportSize({width,height:844});
      for(const tab of ['claims','supply','personnel','goals','relics']){
        await p.click('#tab-'+tab);
        assert(await p.evaluate(()=>document.documentElement.scrollWidth<=innerWidth+1),'Overflow '+width+' '+tab);
        assert(await p.locator('#portrait').evaluate(async i=>{await i.decode();return i.naturalWidth===96}));
      }
    }
    await p.click('#back');await p.click('[data-credits]');assert.equal(await p.locator('dialog[open]').count(),1);
    assert.deepEqual(errors,[]);console.log('OK · título, 5 setores, 5 funcionários, 10 fotografias, assinatura, 2 idiomas, teclado e 5 larguras · '+url);
  }finally{await browser.close()}
}
run().catch(e=>{console.error(e);process.exitCode=1});
