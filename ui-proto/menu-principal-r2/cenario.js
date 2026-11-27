// O fundo e a figura partilham a grade de exibição do Godot. O menu só
// redesenha quando as imagens chegam ou a janela muda de tamanho.
(() => {
  const canvas = document.getElementById('world');
  const stage = document.getElementById('stage');
  const forge = new Image();
  const baron = new Image();

  function draw() {
    const size = stage.getBoundingClientRect();
    const scale = Math.max(1, Math.round(Math.min(size.width / 640, size.height / 360)));
    const w = Math.ceil(size.width / scale);
    const h = Math.ceil(size.height / scale);
    const narrow = w / h < 1.18;
    const compact = w / h <= .75;
    const logoScale = Math.max(1, Math.floor((narrow ? size.width * .84 : size.width * .53) / 292 + .16));
    stage.style.setProperty('--logo-width', Math.min(size.width * .87,292 * logoScale) + 'px');
    canvas.width = w; canvas.height = h;
    const ctx = canvas.getContext('2d');
    ctx.imageSmoothingEnabled = false;
    ctx.fillStyle = '#151a24';
    ctx.fillRect(0,0,w,h);
    if (forge.naturalWidth) {
      const zoom = Math.max(w / forge.naturalWidth, h / forge.naturalHeight);
      const fw = Math.ceil(forge.naturalWidth * zoom);
      const fh = Math.ceil(forge.naturalHeight * zoom);
      ctx.drawImage(forge, Math.round((w-fw)*.4), Math.round((h-fh)*.4), fw, fh);
      ctx.fillStyle = 'rgba(17,26,38,.18)';
      ctx.fillRect(0,0,w,h);
    }
    // A esquerda precisa sustentar letras claras até sobre o fogo da Forja.
    const shade = ctx.createLinearGradient(0,0,w,0);
    shade.addColorStop(0,'rgba(12,23,34,.82)');
    shade.addColorStop(.28,'rgba(12,23,34,.63)');
    shade.addColorStop(.54,'rgba(15,22,29,.15)');
    shade.addColorStop(1,'rgba(15,22,29,0)');
    ctx.fillStyle = shade; ctx.fillRect(0,0,w,h);
    if (baron.naturalWidth) {
      const bh = Math.round(h * (compact ? .63 : narrow ? .78 : 1));
      const bw = Math.round(bh * baron.naturalWidth / baron.naturalHeight);
      const x = compact ? Math.round((w-bw)*.7) : w-bw;
      const y = narrow ? 0 : h-bh;
      ctx.drawImage(baron,x,y,bw,bh);
    }
    if (narrow) {
      const floor = ctx.createLinearGradient(0,h*.40,0,h*.85);
      floor.addColorStop(0,'rgba(13,23,32,0)');
      floor.addColorStop(.53,'rgba(13,23,32,.76)');
      floor.addColorStop(1,'rgba(13,23,32,.97)');
      ctx.fillStyle = floor; ctx.fillRect(0,0,w,h);
    }
  }
  forge.onload = baron.onload = draw;
  forge.src = 'arte/forja-godot.png';
  baron.src = 'arte/barao-pixel.png';
  new ResizeObserver(draw).observe(stage);
  draw();
})();
