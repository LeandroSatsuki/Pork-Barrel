// Exercita as regressões de navegação e os mesmos anexos na edição offline.
const assert = require('node:assert/strict');
const path = require('node:path');
const {chromium} = require(path.resolve(__dirname, '../../../../tools/asset-kit/node_modules/playwright'));
const url = process.argv[2] || 'http://127.0.0.1:8157/agencia-pixel/';
const capturar = process.argv.includes('--capturar');

async function executar(){
  const browser = await chromium.launch({channel:'chrome',headless:true});
  try {
    const page = await browser.newPage({viewport:{width:1360,height:768}});
    const erros=[];
    page.on('pageerror', error=>erros.push(error.message));
    page.on('requestfailed', request=>erros.push(request.url().slice(0,120)));
    page.on('response', response=>{if(response.status()>=400)erros.push(response.url())});
    async function captura(nome) {
      if(capturar)await page.screenshot({path:path.join(__dirname,'verificacao',nome+'.jpg'),quality:87});
    }
    await page.goto(url);
    await page.evaluate(()=>document.fonts.ready);
    await captura('capa');
    await page.click('#play');
    await page.evaluate(()=>document.fonts.ready);
    const foto = page.locator('.site-photo');
    const tamanhoFoto = ()=>foto.evaluate(async image=>{await image.decode();return [image.naturalWidth,image.naturalHeight]});
    assert.equal(await page.locator('.docket').count(),5);
    await tamanhoFoto();
    await captura('forja');
    for(const id of ['forja','porto','mansao','moinho','torre']){
      await page.locator('[data-id='+id+']').click();
      const legenda=await foto.getAttribute('alt');
      assert.deepEqual(await tamanhoFoto(),[480,270]);
      assert.equal(await page.locator('.clause').count(),2);
      await page.locator('.photo-arrow').last().click();
      assert.deepEqual(await tamanhoFoto(),[480,270]);
      assert.notEqual(await foto.getAttribute('alt'),legenda);
    }
    await page.locator('.sign').click();
    assert.equal(await page.locator('.imprint').count(),1);
    await captura('assinado');
    await page.locator('#tab-supply').click();
    assert.equal(await page.locator('.arm-slot').count(),5);
    await page.locator('.arm-slot').first().press('End');
    assert.equal(await page.locator('.arm-name').innerText(),'Carrinho');
    await page.locator('.arm-slot').first().press('Home');
    await page.locator('#content').evaluate(async host=>Promise.all([...host.querySelectorAll('img')].map(img=>img.decode())));
    await captura('armario');
    for(const tab of ['personnel','goals','relics','claims'])await page.locator('#tab-'+tab).click();
    assert.equal(await page.locator('.docket[aria-pressed=true]').getAttribute('data-id'),'torre');
    assert.equal(await page.locator('.signature').count(),1);
    await page.locator('.gear').click();
    await page.locator('#modal select').selectOption('en');
    await page.locator('.dialog-back').click();
    assert.equal(await page.locator('.contract-title').innerText(),'Inspection agreement');
    await captura('contrato-en');
    await page.locator('.sign').click();
    assert.equal(await page.locator('.signature').count(),0);
    for(const width of [320,390,768,1360,2560]){
      await page.setViewportSize({width,height:844});
      const first=page.locator('.docket').first();
      await first.press('End');
      const [esq,dir,visEsq,visDir,overflow] = await page.evaluate(()=>{
        const a=document.querySelector('.docket[aria-pressed=true]').getBoundingClientRect();
        const b=document.querySelector('.files').getBoundingClientRect();
        return [a.left,a.right,b.left,b.right,document.documentElement.scrollWidth-innerWidth];
      });
      assert(esq>=visEsq-1 && dir<=visDir+1,'Seleção fora da gaveta em '+width);
      assert(overflow<=1,'Overflow horizontal em '+width+': '+overflow);
      if(width===390) await captura('estreito');
    }
    await page.click('#back');await page.click('[data-credits]');await page.locator('.dialog-back').click();
    const fontes=await page.evaluate(()=>['Pixelify','Jersey'].every(f=>document.fonts.check('16px '+f)));
    assert(fontes);
    assert.deepEqual(erros,[]);
    console.log('OK · 5 dossiês, 10 fotos, assinatura, idioma, setores, teclado, fontes e 5 larguras · '+url);
  } finally { await browser.close() }
}
executar().catch(error=>{console.error(error);process.exitCode=1});
