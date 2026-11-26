#!/usr/bin/env node
// Pork Barrel r27: pacing com duas moedas (Amarração A, D060/D061).
// Cópia estendida do tools/pacing-sim (o README manda estender no projeto quando a regra não cabe no formato).
//   coroas (comissão)  -> Venda da Edna (ferramentas) e a cota da semana
//   horas (Banco)      -> Plano de Carreira (a árvore)
// Cada contrato: coroas = comissão × habilidade × ruído; horas = sobra do turno (só com laudo limpo, com teto) +
// fatia das metas do Coach. Escolha do cenário proporcional ao ganho (o modelo corrigido no r26).
// Uso: node pacing_r27.mjs <config.json> [--md saida.md]
import { readFileSync, writeFileSync } from 'node:fs';

const args = process.argv.slice(2);
const E = JSON.parse(readFileSync(args[0], 'utf8'));
const opt = (k, d) => (args.includes(k) ? args[args.indexOf(k) + 1] : d);
const SEEDS = Number(opt('--seeds', 40));

function rng(seed) {
  return () => { seed |= 0; seed = (seed + 0x6d2b79f5) | 0; let t = Math.imul(seed ^ (seed >>> 15), 1 | seed); t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t; return ((t ^ (t >>> 14)) >>> 0) / 4294967296; };
}

function simular(p, seed) {
  const r = rng(seed);
  const tem = new Set();
  let coroas = 0, horas = 0, run = 0, fimArvore = null, fimEdna = null, c11 = null, c30 = null;   // r31: coroas paradas no contrato 11 e 30
  const sobraHoras = []; // horas paradas no banco ao fim de cada semana com a árvore já esgotada
  const semanasCota = []; // por semana: [comissões, cota, fechou]
  let semana = 1, comissoesSemana = 0;
  const ups = E.upgrades;
  const mult = () => ups.filter((u) => tem.has(u.id)).reduce((m, u) => m * (u.ganho ?? 1), 1);
  while (run < 400 && !(fimArvore && fimEdna && run >= 30)) {   // pelo menos 10 semanas, para a cota
    run++;
    const areas = E.areas.map((a) => ({ a, g: a.ganho * (1 + (r() * 2 - 1) * 0.1) }));
    let x = r() * areas.reduce((t, o) => t + o.g, 0), esc = areas[0];
    for (const o of areas) { x -= o.g; if (x <= 0) { esc = o; break; } }
    const v = 1 + (r() * 2 - 1) * (E.variacao ?? 0.25);
    const com = E.comissao_base * esc.a.ganho * mult() * p.habilidade * v - (E.pressa_coroas ? 0 : p.pressa_coroas ?? 0);
    coroas += Math.max(0, com);
    comissoesSemana += Math.max(0, com);
    // horas do turno: só com laudo limpo (chance do perfil), sobra × taxa, com teto
    let h = 0;
    if (r() < p.limpo) h += Math.min(E.horas_teto, Math.floor(p.sobra * (0.6 + r() * 0.8) * E.horas_por_s));
    h += p.metas_h * (0.8 + r() * 0.4) * mult();
    horas += h;
    // compras: Edna em coroas (mais barato primeiro), árvore em horas (ordem do ramo)
    for (let g = 0; g < 40; g++) {
      const disp = ups.filter((u) => !tem.has(u.id) && (u.requer ?? []).every((q) => tem.has(q)) && (u.moeda === 'horas' ? horas : coroas) >= u.custo);
      if (!disp.length) break;
      disp.sort((a, b) => a.custo - b.custo);
      const u = disp[0];
      if (u.moeda === 'horas') horas -= u.custo; else coroas -= u.custo;
      tem.add(u.id);
    }
    if (run === 11) c11 = coroas;
    if (run === 30) c30 = coroas;
    if (!fimArvore && ups.filter((u) => u.moeda === 'horas').every((u) => tem.has(u.id))) fimArvore = run;
    if (!fimEdna && ups.filter((u) => u.moeda !== 'horas').every((u) => tem.has(u.id))) fimEdna = run;
    if (run % 3 === 0) {
      const cota = E.cota_frac * E.pedido_semana * Math.pow(1 + E.cota_sobe, semana - 1);
      semanasCota.push([comissoesSemana, cota, comissoesSemana >= cota]);
      if (comissoesSemana >= cota) semana++; else semana = 1;
      comissoesSemana = 0;
      if (fimArvore) sobraHoras.push(horas);
    }
  }
  return { runs: Math.max(fimArvore ?? 0, fimEdna ?? 0), fimArvore, fimEdna, horasFim: horas, coroasFim: coroas, semanasCota, c11: c11 ?? coroas, c30: c30 ?? coroas };
}

const out = [`# Pacing r27 (duas moedas): ${E.jogo}`, '', `${SEEDS} sementes por perfil. 1 contrato = 1 run; 3 por semana.`, ''];
out.push('| Perfil | Árvore (horas) acaba no contrato | Edna (coroas) acaba no contrato | Fim de tudo | Semana do fim | Coroas paradas no contrato 11 | Coroas paradas no contrato 30 | Cota: semanas seguidas fechadas desde a 1ª |');
out.push('|---|---|---|---|---|---|---|---|');
const R = {};
for (const [nome, p] of Object.entries(E.jogadores)) {
  const rs = Array.from({ length: SEEDS }, (_, i) => simular(p, 1000 + i));
  const med = (f) => (rs.reduce((t, x) => t + f(x), 0) / rs.length);
  const seguidas = rs.map((x) => { let n = 0; for (const s of x.semanasCota) { if (s[2]) n++; else break; } return n; });
  R[nome] = { arvore: med((x) => x.fimArvore ?? 400), edna: med((x) => x.fimEdna ?? 400), fim: med((x) => x.runs), coroas: med((x) => x.coroasFim), c11: med((x) => x.c11), c30: med((x) => x.c30), seguidas: seguidas.reduce((a, b) => a + b, 0) / rs.length };
  out.push(`| ${nome} | ${R[nome].arvore.toFixed(1)} | ${R[nome].edna.toFixed(1)} | ${R[nome].fim.toFixed(1)} | ${(R[nome].fim / 3).toFixed(1)} | ${Math.round(R[nome].c11)} | ${Math.round(R[nome].c30)} | ${R[nome].seguidas.toFixed(2)} |`);
}
const md = out.join('\n') + '\n';
if (args.includes('--md')) writeFileSync(opt('--md'), md);
console.log(md);
console.log(JSON.stringify(R));
