// Matrizes originais. Cada unidade do desenho corresponde a um pixel do arquivo.
const fs = require('node:fs');
const path = require('node:path');
const sharp = require(path.resolve(__dirname,'../../../../tools/asset-kit/node_modules/sharp'));
const dir = path.join(__dirname,'arte');
const original = fs.readFileSync(path.join(__dirname,'../menu-setores/arte/selo-pb.svg'),'utf8');
const content = original.slice(original.indexOf('<defs>'),original.indexOf('</svg>'));
const ink='#252c38', dark='#413b47', bronze='#9f7859', gold='#ccb37d', edge='#e5cda0', red='#9c594a', blue='#526976', sage='#89958b';
const p=(color,d)=>'<path fill="'+color+'" d="'+d+'"/>';
const svg=(w,h,inside)=>Buffer.from('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 '+w+' '+h+'" width="'+w+'" height="'+h+'" shape-rendering="crispEdges">'+inside+'</svg>');
const icons={
  settings:p(gold,'M9 2h6v3h2l2-2 3 4-2 2v2h3v5h-3v2l1 1-3 3-2-2h-2v3H9v-3H7l-2 2-3-4 2-2v-2H1V9h3V8L2 6l3-3 2 2h2z')+p(ink,'M9 8h6v2h2v5h-2v2H9v-2H7v-5h2z'),
  claims:p(dark,'M3 5h14l3 3v14H3z')+p(bronze,'M2 4h14l3 3v13H2z')+p(edge,'M4 1h13l4 4v13H4z')+p(gold,'M16 1v5h5zM6 8h11v1H6zm0 3h8v1H6z')+p(red,'M14 13h4v1h2v4h-1v4l-3-2-2 2v-4h-1v-4h1z'),
  personnel:p(ink,'M2 5h20v16H2z')+p(bronze,'M3 6h18v14H3z')+p(gold,'M4 7h16v11H4z')+p(dark,'M6 10h4v4H6zm-1 5h6v2H5zm8-5h6v1h-6zm0 4h5v1h-5z')+p(sage,'M9 3h6v5H9z'),
  supply:p(ink,'M2 8h5V4h10v4h5v13H2z')+p(gold,'M8 4h8v1H8zM3 8h18v4H3z')+p(bronze,'M3 13h18v6H3z')+p(red,'M5 9h14v2H5z')+p(edge,'M10 11h4v4h-4z')+p(dark,'M9 6h6v2H9z'),
  goals:p(dark,'M3 3h14v3h4v14H3z')+p(edge,'M4 3h12v3h4v13H4z')+p(bronze,'M6 15h2v2H6zm4-2h2v4h-2zm4-3h2v7h-2z')+p(red,'M5 11h3V9h3V7h3V5h3v4h-2V8h-2v2h-3v2H5z'),
  relics:p(ink,'M2 7h20v13H2z')+p(bronze,'M3 9h18v10H3z')+p(gold,'M1 5h22v5H1z')+p(edge,'M2 5h19v1H2zm6 7h8v4H8z')+p(dark,'M10 13h4v1h-4z')
};
async function build(){
  for(const [id,design] of Object.entries(icons)) await sharp(svg(24,24,design)).png().toFile(path.join(dir,id+'.png'));
  const quill=p(bronze,'M2 9h5l8 8 4 9 7 13-3 1-10-13-6-5-3-6z')+p(gold,'M3 9h3l6 6 3 8-5-3-4-5z')+p(edge,'M3 9h3l3 3H6z');
  const field=p(ink,'M11 9l25-5 25 5v19l-3 7-7 8-15 9-15-9-7-8-3-7z')+p(gold,'M13 10l23-4 23 4v17l-3 8-8 8-12 6-12-6-8-8-3-8z')+p(dark,'M16 12l20-4 20 4v16l-4 8-7 6-9 5-9-5-7-6-4-8z')+p(blue,'M18 13l18-4 17 4v13H18z');
  const face='<svg x="18" y="14" width="36" height="25" viewBox="0 0 160 110">'+content.replace('#95594f',edge)+'</svg>';
  const ribbon=p(ink,'M4 39h12v-2h39v2h13l-4 5 3 5H54v3H18v-3H5l3-5z')+p(red,'M5 40h13v-2h36v2h13l-4 4 2 4H52v3H20v-3H7l2-4z')+p(bronze,'M20 39h32v2H20z');
  await sharp(svg(72,54,quill+'<g transform="translate(72 0) scale(-1 1)">'+quill+'</g>'+field+face+ribbon)).png().toFile(path.join(dir,'brasao.png'));
  await sharp(svg(76,17,'<path fill="none" stroke="#394759" stroke-width="1.2" d="M1 14Q14 3 18 2T10 12Q6 16 18 9T22 11Q28 6 28 11L34 6 32 11 43 6 39 10 55 7M19 15 72 10"/>')).png().toFile(path.join(dir,'rubrica.png'));
  const {data,info}=await sharp(Buffer.from(original)).resize(72,50).ensureAlpha().raw().toBuffer({resolveWithObject:true});
  for(let i=0;i<data.length;i+=4){data[i]=144;data[i+1]=64;data[i+2]=53;data[i+3]=data[i+3]>=128?255:0}
  await sharp(data,{raw:{width:info.width,height:info.height,channels:4}}).png().toFile(path.join(dir,'selo.png'));
  await sharp(path.join(__dirname,'../../game/assets/modelos/mansao/mesa_trabalho_0.png'))
    .extract({left:2,top:197,width:64,height:42}).png().toFile(path.join(dir,'madeira.png'));
}
build().catch(e=>{console.error(e);process.exitCode=1});
