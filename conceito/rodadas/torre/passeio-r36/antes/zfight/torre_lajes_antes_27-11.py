"""Torre r3 (D047): pisos, lajes e muretas de pedra com UV planar no mundo e texturas que repetem (sem emenda).
Gera GLBs prontos (metros, eixo da torre na origem, y do mundo):
  piso_terreo.glb      disco do terreo (r 1,0..4,9, topo em y 0) -- substitui os 12 piso_setor
  piso_setor.glb       o mesmo piso em setor de 30 graus (compatibilidade; UV no mundo do setor)
  laje_galeria.glb     laje de 2,4 m + muretas da galeria
  laje_laboratorio.glb laje de 4,0 m + muretas e bordas retas do laboratorio
  laje_terraco.glb     laje de 8,0 m + parapeito e muretas do terraco
As mascaras das lajes copiam as condicoes de sala.gd (_torre / _terraco, r21) e os arcos de guarda-corpo (_arco).
Uso: py -3.12 torre_lajes.py <pasta_saida>
"""
from __future__ import annotations

import io
import json
import math
import struct
import sys
from pathlib import Path

import numpy as np
from PIL import Image

sys.path.insert(0, str(Path(__file__).resolve().parent))
import estilo_fd as E  # noqa: E402

PX_M = 32            # 32 px/m, como a arquitetura da Forge
RAMPA = [tuple(int(c[i:i + 2], 16) for i in (1, 3, 5)) for c in E.PALETAS["A3tc"]["pedra_azul"]]


# ------------------------------------------------------------------------------------------------ texturas
def _h(a, b, s):
    v = (np.asarray(a, np.int64) * 374761393 + np.asarray(b, np.int64) * 668265263 + s * 2147483647) & 0xFFFFFFFF
    v = (v ^ (v >> 13)) * 1274126177 & 0xFFFFFFFF
    return ((v ^ (v >> 16)) & 0xFFFF) / 65535.0


def _img(tons):
    rgb = np.array(RAMPA, np.uint8)[np.clip(tons, 0, 5)]
    return Image.fromarray(rgb, "RGB")


def tex_lajota(n=64, pedras=11, seed=7):
    """Lajotas irregulares (Voronoi no toro), 2 m por ladrilho. Junta escura, filete claro em cima/esquerda."""
    rng = np.random.default_rng(seed)
    pts = rng.uniform(0, n, (pedras, 2))
    yy, xx = np.mgrid[0:n, 0:n] + 0.5
    d = []
    for px, py in pts:
        dx = np.abs(xx - px)
        dx = np.minimum(dx, n - dx)
        dy = np.abs(yy - py)
        dy = np.minimum(dy, n - dy)
        d.append(np.hypot(dx * 1.0, dy * 1.15))
    d = np.array(d)
    o = np.argsort(d, axis=0)
    d1 = np.take_along_axis(d, o[:1], 0)[0]
    d2 = np.take_along_axis(d, o[1:2], 0)[0]
    dono = o[0]
    junta = (d2 - d1) < 1.1
    tom_pedra = np.array([1 + int(_h(k, 3, seed) * 3) for k in range(pedras)])  # 1..3
    t = tom_pedra[dono].copy()
    ruido = _h(xx.astype(int), yy.astype(int), seed + 1)
    t = np.where(ruido > 0.94, t + 1, np.where(ruido < 0.04, t - 1, t))
    t = np.clip(t, 1, 3)
    cima = np.roll(junta, 1, 0) | np.roll(junta, 1, 1)
    baixo = np.roll(junta, -1, 0) | np.roll(junta, -1, 1)
    t = np.where(cima & ~junta, np.minimum(t + 1, 4), t)
    t = np.where(baixo & ~junta & ~cima, np.maximum(t - 1, 1), t)
    t = np.where(junta, 0, t)
    return _img(t)


def tex_parede(w=64, h=32, seed=11):
    """Blocos de cantaria, 2 m x 1 m; v = 0 no topo. Degrade: a fiada de baixo um tom mais escura."""
    t = np.zeros((h, w), int)
    fiada = 8
    for r in range(h // fiada):
        x = int(_h(r, 1, seed) * 12)
        while x < w + 20:
            larg = 10 + int(_h(r, x, seed) * 10)
            tom = 1 + int(_h(r * 7, x, seed + 2) * 3)
            for xi in range(x, x + larg):
                t[r * fiada:(r + 1) * fiada, xi % w] = tom
            t[r * fiada:(r + 1) * fiada, x % w] = 0
            x += larg
        t[r * fiada, :] = np.where(t[r * fiada, :] == 0, 0, np.minimum(t[r * fiada, :] + 1, 4))
        t[(r + 1) * fiada - 1, :] = 0
    yy, xx = np.mgrid[0:h, 0:w]
    rr = _h(xx, yy, seed + 5)
    t = np.where((t > 0) & (rr > 0.88), np.minimum(t + 1, 3), t)
    t = np.where((t > 0) & (yy >= h - fiada), np.maximum(t - 1, 1), t)  # rodape mais escuro
    return _img(t)


def tex_aro(w=32, h=8, seed=13):
    """Aro claro de pedra (como o do poco): tom 3-4, junta a cada 0,5 m, filete no topo."""
    t = np.full((h, w), 3)
    t[0, :] = 5
    t[1, :] = 4
    t[:, ::16] = 1
    t[h - 1, :] = 2
    rr = _h(*np.mgrid[0:h, 0:w], seed)
    t = np.where((t == 3) & (rr > 0.8), 4, t)
    return _img(t)


# ------------------------------------------------------------------------------------------------ malha
class Malha:
    def __init__(self):
        self.grupos = {}  # material -> (pos, nor, uv, idx)

    def quad(self, mat, p, n, uv):
        g = self.grupos.setdefault(mat, ([], [], [], []))
        base = len(g[0])
        g[0].extend(p)
        g[1].extend([n] * 4)
        g[2].extend(uv)
        g[3].extend([base, base + 1, base + 2, base, base + 2, base + 3])


def _n(p0, p1, p2):
    a, b = np.subtract(p1, p0), np.subtract(p2, p0)
    c = np.cross(a, b)
    return tuple(c / (np.linalg.norm(c) + 1e-12))


def quad_auto(m, mat, p, uvfn, fora=None):
    """Quad p0..p3; com 'fora' (direcao para fora), inverte a ordem se a normal apontar para dentro."""
    n = _n(p[0], p[1], p[2])
    if fora is not None and np.dot(n, fora) < 0:
        p = p[::-1]
        n = tuple(-c for c in n)
    m.quad(mat, p, n, [uvfn(q, n) for q in p])


def _rad(a):
    t = math.radians(a)
    return (math.cos(t), 0.0, math.sin(t))


def _tan(a):
    t = math.radians(a)
    return (-math.sin(t), 0.0, math.cos(t))


CIMA, BAIXO = (0.0, 1.0, 0.0), (0.0, -1.0, 0.0)


def uv_topo(q, n, m_tile=2.0):
    return (q[0] / m_tile, q[2] / m_tile)


def pol(r, a, y):
    t = math.radians(a)
    return (r * math.cos(t), y, r * math.sin(t))


def laje(m, cond, r_min, r_max, y, esp, dr=0.1, da=0.5, amax=4.0, mat_topo="lajota", mat_lado="parede"):
    """Laje por mascara polar: celulas (dr x da) onde cond(r, t) vale; topo e fundo em lajota com UV planar XZ;
    lados (onde a vizinha nao vale) em parede, com v = 0 na borda de cima."""
    nr = int(round((r_max - r_min) / dr))
    na = int(round(360 / da))
    rs = r_min + (np.arange(nr) + 0.5) * dr
    ts = (np.arange(na) + 0.5) * da
    M = np.array([[bool(cond(r, t)) for t in ts] for r in rs])
    yb = y - esp

    def lado_v(q, n):
        if abs(n[1]) > 0.5:
            return uv_topo(q, n)
        r = math.hypot(q[0], q[2])
        if abs(n[0] * q[0] + n[2] * q[2]) / (r + 1e-9) > 0.7:  # face de arco (normal radial): u pelo arco
            u = r * math.atan2(q[2], q[0]) / 2.0
        else:                                                 # face radial: u pelo raio
            u = r / 2.0
        return (u, (y - q[1]) / 1.0)
    blocos = []
    i = 0
    while i < nr:
        f = i + 1
        while f < nr and np.array_equal(M[f], M[i]):
            f += 1
        blocos.append((i, f))
        i = f
    for (i, f) in blocos:
        r0, r1 = r_min + i * dr, r_min + f * dr
        row = M[i]


        # runs ao longo do angulo (com volta em 360)
        j = 0
        while j < na:
            if not row[j]:
                j += 1
                continue
            k = j
            while k < na and row[k]:
                k += 1
            a0, a1 = j * da, k * da
            nseg = max(1, int(math.ceil((a1 - a0) / amax)))
            for s in range(nseg):
                b0 = a0 + (a1 - a0) * s / nseg
                b1 = a0 + (a1 - a0) * (s + 1) / nseg
                quad_auto(m, mat_topo, [pol(r0, b0, y), pol(r0, b1, y), pol(r1, b1, y), pol(r1, b0, y)], lado_v, CIMA)
                quad_auto(m, mat_topo, [pol(r0, b0, yb), pol(r0, b1, yb), pol(r1, b1, yb), pol(r1, b0, yb)], lado_v, BAIXO)
                # lado de dentro (r0) e de fora (r1), onde a vizinha radial nao vale
                for (rr, viz, sinal) in ((r0, i - 1, -1), (r1, f, 1)):
                    jj0, jj1 = int(round(b0 / da)), int(round(b1 / da))
                    livre = [not (0 <= viz < nr and M[viz][jx % na]) for jx in range(jj0, max(jj1, jj0 + 1))]
                    trechos = [(b0, b1)] if all(livre) else [
                        (max(b0, jx * da), min(b1, (jx + 1) * da)) for jx in range(jj0, max(jj1, jj0 + 1)) if livre[jx - jj0]]
                    for c0, c1 in trechos:
                        fora = tuple(sinal * c for c in _rad((c0 + c1) / 2))
                        quad_auto(m, mat_lado, [pol(rr, c0, yb), pol(rr, c1, yb), pol(rr, c1, y), pol(rr, c0, y)], lado_v, fora)
            # pontas da run (angulo a0 e a1), se nao fechou a volta inteira
            if not (j == 0 and k == na):
                for (aa, sinal) in ((a0, -1), (a1, 1)):
                    fora = tuple(sinal * c for c in _tan(aa))
                    quad_auto(m, mat_lado, [pol(r0, aa, yb), pol(r1, aa, yb), pol(r1, aa, y), pol(r0, aa, y)], lado_v, fora)
            j = k


def mureta(m, r, a, b, y, h, esp=0.2, aro_h=0.08, aro_x=0.03, amax=3.0, corpo="parede", aro="aro"):
    """Mureta curva de pedra (corpo em 'parede', topo em 'aro' claro um pouco mais largo). Sem sobreposicao
    entre segmentos (corte radial), entao nada pisca."""
    n = max(1, int(math.ceil(abs(b - a) / amax)))
    ri, ro = r - esp / 2, r + esp / 2
    yt = y + h - aro_h

    def uvp(q, nn):
        rr = math.hypot(q[0], q[2])
        if abs(nn[1]) > 0.5:
            return uv_topo(q, nn, 1.0)
        if abs(nn[0] * q[0] + nn[2] * q[2]) / (rr + 1e-9) > 0.7:
            return (rr * math.atan2(q[2], q[0]) / 2.0, (y + h - q[1]) / 1.0)
        return (rr / 2.0, (y + h - q[1]) / 1.0)

    def uva(q, nn):
        rr = math.hypot(q[0], q[2])
        if abs(nn[1]) > 0.5:
            return (rr * math.atan2(q[2], q[0]) / 1.0, (rr - ri) / 0.25)
        return (rr * math.atan2(q[2], q[0]) / 1.0 if abs(nn[0] * q[0] + nn[2] * q[2]) / (rr + 1e-9) > 0.7 else rr,
                (y + h - q[1]) / 0.25)
    for k in range(n):
        t0, t1 = a + (b - a) * k / n, a + (b - a) * (k + 1) / n
        tm = (t0 + t1) / 2
        rad = _rad(tm)
        dentro = tuple(-c for c in rad)
        # corpo: fora, dentro (sem topo: o aro cobre; sem fundo: assenta na laje)
        quad_auto(m, corpo, [pol(ro, t0, y), pol(ro, t1, y), pol(ro, t1, yt), pol(ro, t0, yt)], uvp, rad)
        quad_auto(m, corpo, [pol(ri, t0, y), pol(ri, t1, y), pol(ri, t1, yt), pol(ri, t0, yt)], uvp, dentro)
        # aro
        ai, ao, y2 = ri - aro_x, ro + aro_x, y + h
        quad_auto(m, aro, [pol(ai, t0, y2), pol(ai, t1, y2), pol(ao, t1, y2), pol(ao, t0, y2)], uva, CIMA)
        quad_auto(m, aro, [pol(ai, t0, yt), pol(ai, t1, yt), pol(ao, t1, yt), pol(ao, t0, yt)], uva, BAIXO)
        quad_auto(m, aro, [pol(ao, t0, yt), pol(ao, t1, yt), pol(ao, t1, y2), pol(ao, t0, y2)], uva, rad)
        quad_auto(m, aro, [pol(ai, t0, yt), pol(ai, t1, yt), pol(ai, t1, y2), pol(ai, t0, y2)], uva, dentro)
    if abs(b - a) < 359.9:  # pontas
        for t, s in ((a, -1), (b, 1)):
            s = s if b > a else -s
            fora = tuple(s * c for c in _tan(t))
            quad_auto(m, corpo, [pol(ri, t, y), pol(ro, t, y), pol(ro, t, yt), pol(ri, t, yt)], uvp, fora)
            quad_auto(m, aro, [pol(ri - aro_x, t, yt), pol(ro + aro_x, t, yt), pol(ro + aro_x, t, y + h),
                                 pol(ri - aro_x, t, y + h)], uva, fora)


def mureta_reta(m, x0, x1, z, y, h, esp=0.2, aro_h=0.08, aro_x=0.03):
    """Mureta reta ao longo de X (borda reta do laboratorio)."""
    zi, zo, yt, y2 = z - esp / 2, z + esp / 2, y + h - aro_h, y + h

    def uvp(q, nn):
        if abs(nn[1]) > 0.5:
            return uv_topo(q, nn, 1.0)
        return ((q[0] if abs(nn[2]) > 0.5 else q[2]) / 2.0, (y2 - q[1]) / 1.0)

    def uva(q, nn):
        if abs(nn[1]) > 0.5:
            return (q[0], (q[2] - zi) / 0.25)
        return ((q[0] if abs(nn[2]) > 0.5 else q[2]), (y2 - q[1]) / 0.25)

    def caixa(mat, xa, xb, za, zb, ya, yb, uvf, topo=True):
        faces = [
            ([(xa, ya, zb), (xb, ya, zb), (xb, yb, zb), (xa, yb, zb)], (0, 0, 1)),
            ([(xb, ya, za), (xa, ya, za), (xa, yb, za), (xb, yb, za)], (0, 0, -1)),
            ([(xb, ya, zb), (xb, ya, za), (xb, yb, za), (xb, yb, zb)], (1, 0, 0)),
            ([(xa, ya, za), (xa, ya, zb), (xa, yb, zb), (xa, yb, za)], (-1, 0, 0)),
        ]
        if mat == "aro":
            faces.append(([(xa, ya, za), (xb, ya, za), (xb, ya, zb), (xa, ya, zb)], BAIXO))
        if topo:
            faces.append(([(xa, yb, zb), (xb, yb, zb), (xb, yb, za), (xa, yb, za)], CIMA))
        for f, fora in faces:
            quad_auto(m, mat, f, uvf, fora)
    caixa("parede", x0, x1, zi, zo, y, yt, uvp, topo=False)
    caixa("aro", x0 - aro_x, x1 + aro_x, zi - aro_x, zo + aro_x, yt, y2, uva)


# ------------------------------------------------------------------------------------------------ GLB
def grava_glb(caminho, malha, texturas, nome_no, nos=None):
    bin_ = bytearray()
    views, accs, prims, mats, imgs, texs = [], [], [], [], [], []

    def add_view(data, target=None):
        while len(bin_) % 4:
            bin_.append(0)
        off = len(bin_)
        bin_.extend(data)
        v = {"buffer": 0, "byteOffset": off, "byteLength": len(data)}
        if target:
            v["target"] = target
        views.append(v)
        return len(views) - 1

    for i, (mat, img) in enumerate(texturas.items()):
        buf = io.BytesIO()
        img.save(buf, "PNG")
        iv = add_view(buf.getvalue())
        imgs.append({"bufferView": iv, "mimeType": "image/png", "name": mat})
        texs.append({"sampler": 0, "source": i})
        mats.append({"name": mat, "pbrMetallicRoughness": {"baseColorTexture": {"index": i}, "metallicFactor": 0.0,
                                                           "roughnessFactor": 1.0}, "doubleSided": False})
    nomes_mat = list(texturas)
    for mat, (pos, nor, uv, idx) in malha.grupos.items():
        P = np.array(pos, np.float32)
        N = np.array(nor, np.float32)
        U = np.array(uv, np.float32)
        I = np.array(idx, np.uint32)
        a_p = len(accs)
        accs.append({"bufferView": add_view(P.tobytes(), 34962), "componentType": 5126, "count": len(P), "type": "VEC3",
                     "min": P.min(0).tolist(), "max": P.max(0).tolist()})
        accs.append({"bufferView": add_view(N.tobytes(), 34962), "componentType": 5126, "count": len(N), "type": "VEC3"})
        accs.append({"bufferView": add_view(U.tobytes(), 34962), "componentType": 5126, "count": len(U), "type": "VEC2"})
        accs.append({"bufferView": add_view(I.tobytes(), 34963), "componentType": 5125, "count": len(I), "type": "SCALAR"})
        prims.append({"attributes": {"POSITION": a_p, "NORMAL": a_p + 1, "TEXCOORD_0": a_p + 2}, "indices": a_p + 3,
                      "material": nomes_mat.index(mat)})
    doc = {"asset": {"version": "2.0", "generator": "torre_lajes.py (Pork Barrel r3)"},
           "scene": 0, "scenes": [{"nodes": [0]}],
           "nodes": [{"name": nome_no, "mesh": 0, **({"children": list(range(1, 1 + len(nos)))} if nos else {})}]
           + [{"name": k, "translation": list(v)} for k, v in (nos or {}).items()],
           "meshes": [{"name": nome_no, "primitives": prims}], "materials": mats, "textures": texs, "images": imgs,
           "samplers": [{"magFilter": 9728, "minFilter": 9728, "wrapS": 10497, "wrapT": 10497}],
           "accessors": accs, "bufferViews": views, "buffers": [{"byteLength": len(bin_)}]}
    js = json.dumps(doc, separators=(",", ":")).encode()
    js += b" " * (-len(js) % 4)
    while len(bin_) % 4:
        bin_.append(0)
    total = 12 + 8 + len(js) + 8 + len(bin_)
    with open(caminho, "wb") as f:
        f.write(struct.pack("<III", 0x46546C67, 2, total))
        f.write(struct.pack("<II", len(js), 0x4E4F534A))
        f.write(js)
        f.write(struct.pack("<II", len(bin_), 0x004E4942))
        f.write(bin_)
    ntri = sum(len(g[3]) // 3 for g in malha.grupos.values())
    return ntri


# ------------------------------------------------------------------------------------------------ pecas (sala.gd r21)
def _t(t):
    return t % 360.0


def cond_galeria(r, t):
    t = _t(t)
    r_fora = 3.42 if ((177.0 <= t <= 182.0) or t >= 352.0 or t <= 12.0) else 3.3
    return 1.7 <= r <= r_fora and (t >= 354.0 or t <= 182.0)


def cond_laboratorio(r, t):
    t = _t(t)
    z = r * math.sin(math.radians(t))
    if z > -0.4 or r > 4.45 or r < 1.35:
        return False
    return not ((r > 3.25 and t >= 175.0 and not (235.0 <= t <= 245.0)) or (1.5 < r < 2.8 and 178.0 <= t <= 208.0))


def cond_terraco(r, t):
    t = _t(t)
    if r > 4.45 or r < 1.35:
        return False
    return not (r > 3.3 and 144.5 <= t <= 206.0)


def main():
    out = Path(sys.argv[1])
    out.mkdir(parents=True, exist_ok=True)
    tex = {"lajota": tex_lajota(), "parede": tex_parede(), "aro": tex_aro()}
    for nome, img in tex.items():
        img.resize((img.width * 4, img.height * 4), Image.NEAREST).save(out / f"_tex_{nome}_x4.png")
    rel = {}

    # terreo: disco inteiro e o setor de 30 graus
    m = Malha()
    laje(m, lambda r, t: True, 1.0, 4.9, 0.0, 0.2, amax=3.0)
    rel["piso_terreo"] = grava_glb(out / "piso_terreo.glb", m, {k: tex[k] for k in ("lajota", "parede")}, "piso_terreo")
    m = Malha()
    laje(m, lambda r, t: _t(t) <= 30.0, 1.0, 4.9, 0.0, 0.2, amax=3.0)
    rel["piso_setor"] = grava_glb(out / "piso_setor.glb", m, {k: tex[k] for k in ("lajota", "parede")}, "piso_setor")

    # galeria 2,4 m
    m = Malha()
    laje(m, cond_galeria, 1.6, 3.5, 2.4, 0.25)
    mureta(m, 1.65, -6.0, 144.0, 2.4, 1.0)
    mureta(m, 3.5, 12.0, 166.0, 2.4, 1.0)
    rel["laje_galeria"] = grava_glb(out / "laje_galeria.glb", m, tex, "laje_galeria")

    # laboratorio 4,0 m
    m = Malha()
    laje(m, cond_laboratorio, 1.3, 4.5, 4.0, 0.25)
    mureta(m, 1.35, 180.0, 360.0, 4.0, 0.9)
    mureta(m, 2.85, 186.0, 207.0, 4.0, 1.0)
    mureta(m, 1.47, 186.0, 207.0, 4.0, 1.0)
    mureta(m, 3.2, 182.0, 231.0, 4.0, 1.0)
    mureta(m, 3.2, 246.5, 352.0, 4.0, 1.0)
    for cx, w in ((-2.975, 0.55), (-1.475, 0.25), (2.275, 1.85)):
        mureta_reta(m, cx - w / 2, cx + w / 2, -0.4, 4.0, 1.0, esp=0.12)
    rel["laje_laboratorio"] = grava_glb(out / "laje_laboratorio.glb", m, tex, "laje_laboratorio")

    # terraco 8,0 m (Observatorio)
    m = Malha()
    laje(m, cond_terraco, 1.3, 4.5, 8.0, 0.3)
    mureta(m, 1.35, 0.0, 360.0, 8.0, 0.9)
    mureta(m, 4.65, 0.0, 360.0, 8.0, 1.0, esp=0.4)
    mureta(m, 3.2, 154.0, 206.0, 8.0, 1.0)
    rel["laje_terraco"] = grava_glb(out / "laje_terraco.glb", m, tex, "laje_terraco")
    # espiral com mureta e alma (mesmos nos da escada_espiral: base e topo no meio da largura, r 4,0)
    for nome, sobe, degraus in (("escada_espiral_mureta", 1.0, 4), ("escada_espiral_08_mureta", 0.8, 4),
                                ("escada_espiral_suave_mureta", 0.32, 2)):
        m = Malha()
        escada(m, sobe, degraus)
        nos = {"base": pol(4.0, 0.0, 0.0), "topo": pol(4.0, 22.5, sobe)}
        rel[nome] = grava_glb(out / f"{nome}.glb", m, tex, nome, nos)
    m = Malha()
    laje(m, lambda r, t: 0.0 <= _t(t) <= 22.5, 3.35, 4.45, 0.8, 0.8, dr=0.05, da=0.25, amax=3.0, mat_topo="lajota",
         mat_lado="parede")
    rel["escada_enchimento"] = grava_glb(out / "escada_enchimento.glb", m, tex, "escada_enchimento")
    rel.update(patio(out, tex))
    for k, v in rel.items():
        print(f"{k}: {v} triangulos")


# ------------------------------------------------------------------------------------------------ patio-jardim (r3, D048)
SEBE = ["#06121a", "#0f2a2c", "#1a4440", "#2a6150", "#3f7f60", "#7fb889"]
TERRA = ["#0c0a10", "#1e1820", "#2e2428", "#40322f", "#564436", "#7a6450"]
CIANO, MAGENTA = (120, 240, 235), (240, 110, 220)


def _img_rampa(tons, rampa):
    cores = np.array([tuple(int(c[i:i + 2], 16) for i in (1, 3, 5)) for c in rampa], np.uint8)
    return cores[np.clip(tons, 0, 5)]


def tex_folha(n=32, seed=21):
    """Folhagem de sebe em pixel grande, 1 m por ladrilho: folhas de 3-4 px em 3 tons com sombra entre elas;
    ciano e magenta so em pontos de 1 px (raros)."""
    t = np.full((n, n), 1)
    rng = np.random.default_rng(seed)
    for _ in range(70):
        cx, cy = rng.integers(0, n, 2)
        tom = int(rng.choice([2, 3, 3, 4]))
        forma = [(0, 0), (1, 0), (0, 1), (1, 1), (2, 1), (1, 2)] if rng.random() < 0.5 else [(0, 0), (1, 0), (-1, 1), (0, 1), (0, 2)]
        for dx, dy in forma:
            t[(cy + dy) % n, (cx + dx) % n] = tom
        t[(cy + 2) % n, (cx + 2) % n] = 0  # sombra embaixo da folha
        if tom >= 3:
            t[cy % n, cx % n] = min(tom + 1, 5)  # brilho na ponta
    rgb = _img_rampa(t, SEBE)
    for _ in range(2):
        x, y = rng.integers(0, n, 2)
        rgb[y, x] = CIANO
    x, y = rng.integers(0, n, 2)
    rgb[y, x] = MAGENTA
    return Image.fromarray(rgb, "RGB")


def tex_terra(n=32, seed=23):
    """Terra escura batida com torroes e seixos, 1 m por ladrilho."""
    yy, xx = np.mgrid[0:n, 0:n]
    r = _h(xx // 2, yy // 2, seed)
    t = np.where(r > 0.75, 3, np.where(r < 0.2, 1, 2))
    r2 = _h(xx, yy, seed + 1)
    t = np.where(r2 > 0.97, 5, t)
    t = np.where((r2 > 0.93) & (r2 <= 0.97), 4, t)
    return Image.fromarray(_img_rampa(t, TERRA), "RGB")


def laje_xy(m, cond, x0, x1, z0, z1, y, esp, d=0.1, materiais=("lajota", "terra")):
    """Laje cartesiana: cada celula d x d recebe o material de cond(x, z) (indice em 'materiais', ou None = vazio).
    Topo com UV planar XZ; lados de cada material onde a vizinha e vazia."""
    nx, nz = int(round((x1 - x0) / d)), int(round((z1 - z0) / d))
    xs = x0 + (np.arange(nx) + 0.5) * d
    zs = z0 + (np.arange(nz) + 0.5) * d
    M = np.array([[cond(x, z) for x in xs] for z in zs], dtype=object)
    yb = y - esp
    for k in range(nz):
        za, zb = z0 + k * d, z0 + (k + 1) * d
        i = 0
        while i < nx:
            v = M[k][i]
            j = i + 1
            while j < nx and M[k][j] == v:
                j += 1
            if v is not None:
                xa, xb = x0 + i * d, x0 + j * d
                mat = materiais[v]
                quad_auto(m, mat, [(xa, y, za), (xb, y, za), (xb, y, zb), (xa, y, zb)], uv_topo, CIMA)
            i = j
    # contorno (uma vez, em 'parede')
    def uvl(q, nn):
        return ((q[0] if abs(nn[2]) > 0.5 else q[2]) / 2.0, (y - q[1]) / 1.0)
    for k in range(nz):
        for i in range(nx):
            if M[k][i] is None:
                continue
            xa, xb, za, zb = x0 + i * d, x0 + (i + 1) * d, z0 + k * d, z0 + (k + 1) * d
            if i == 0 or M[k][i - 1] is None:
                quad_auto(m, "parede", [(xa, yb, za), (xa, yb, zb), (xa, y, zb), (xa, y, za)], uvl, (-1, 0, 0))
            if i == nx - 1 or M[k][i + 1] is None:
                quad_auto(m, "parede", [(xb, yb, za), (xb, yb, zb), (xb, y, zb), (xb, y, za)], uvl, (1, 0, 0))
            if k == 0 or M[k - 1][i] is None:
                quad_auto(m, "parede", [(xa, yb, za), (xb, yb, za), (xb, y, za), (xa, y, za)], uvl, (0, 0, -1))
            if k == nz - 1 or M[k + 1][i] is None:
                quad_auto(m, "parede", [(xa, yb, zb), (xb, yb, zb), (xb, y, zb), (xa, y, zb)], uvl, (0, 0, 1))


def muro_reto(m, p0, p1, y, h, esp, corpo, aro, aro_h=0.08, aro_x=0.03):
    """Muro/sebe reto entre p0 e p1 (x, z) no chao y: corpo + topo um pouco mais largo."""
    d = np.subtract(p1, p0)
    L = float(np.hypot(*d))
    u = d / L
    nrm = np.array([-u[1], u[0]])

    def P(s, t, yy):
        q = np.array(p0) + u * s + nrm * t
        return (float(q[0]), yy, float(q[1]))

    def uvs(q, nn):
        if abs(nn[1]) > 0.5:
            return uv_topo(q, nn, 1.0)
        s = (q[0] - p0[0]) * u[0] + (q[2] - p0[1]) * u[1]
        tt = (q[0] - p0[0]) * nrm[0] + (q[2] - p0[1]) * nrm[1]
        hor = s if abs(nn[0] * u[0] + nn[2] * u[1]) < 0.5 else tt
        return (hor / 1.0, (y + h - q[1]) / 1.0)
    N3 = (float(nrm[0]), 0.0, float(nrm[1]))
    U3 = (float(u[0]), 0.0, float(u[1]))
    yt, y2 = y + h - aro_h, y + h
    e, ea = esp / 2, esp / 2 + aro_x
    for t, fora in ((e, N3), (-e, tuple(-c for c in N3))):
        quad_auto(m, corpo, [P(0, t, y), P(L, t, y), P(L, t, yt), P(0, t, yt)], uvs, fora)
    for s, fora in ((0, tuple(-c for c in U3)), (L, U3)):
        quad_auto(m, corpo, [P(s, -e, y), P(s, e, y), P(s, e, yt), P(s, -e, yt)], uvs, fora)
    a0, a1 = -aro_x, L + aro_x
    quad_auto(m, aro, [P(a0, -ea, y2), P(a1, -ea, y2), P(a1, ea, y2), P(a0, ea, y2)], uvs, CIMA)
    quad_auto(m, aro, [P(a0, -ea, yt), P(a1, -ea, yt), P(a1, ea, yt), P(a0, ea, yt)], uvs, BAIXO)
    for t, fora in ((ea, N3), (-ea, tuple(-c for c in N3))):
        quad_auto(m, aro, [P(a0, t, yt), P(a1, t, yt), P(a1, t, y2), P(a0, t, y2)], uvs, fora)
    for s, fora in ((a0, tuple(-c for c in U3)), (a1, U3)):
        quad_auto(m, aro, [P(s, -ea, yt), P(s, ea, yt), P(s, ea, y2), P(s, -ea, y2)], uvs, fora)


def _pol2(r, t):
    a = math.radians(t)
    return (r * math.cos(a), r * math.sin(a))


def patio(out, tex):
    """Patio-jardim (D048). As pecas do jardim ficam no referencial do jardim de sala.gd (centro na origem, y 0; o
    programador aplica o pivo (0, 11) e o giro de 124 graus). O chao fica no mundo (retangulo do patio)."""
    rel = {}
    tp = dict(tex)
    tp["folha"] = tex_folha()
    tp["terra"] = tex_terra()
    for nome in ("folha", "terra"):
        tp[nome].resize((tp[nome].width * 8, tp[nome].height * 8), Image.NEAREST).save(out / f"_tex_{nome}_x8.png")
    H = 1.15
    # sebes fixas: 3 radiais, as 2 do corredor (146) e o anel de dentro r 2,6 com as passagens de 1 m
    m = Malha()
    for t in (56.0, 236.0, 326.0):
        muro_reto(m, _pol2(2.6, t), _pol2(4.45, t), 0.0, H, 0.3, "folha", "folha", aro_h=0.15, aro_x=0.04)
    tc = 146.0
    rad = np.array(_pol2(1.0, tc))
    tg = np.array([-rad[1], rad[0]])
    for sz in (-0.65, 0.65):
        x1 = 3.45 if sz > 0 else 4.45
        p0 = rad * 2.6 + tg * sz
        p1 = rad * x1 + tg * sz
        muro_reto(m, tuple(p0), tuple(p1), 0.0, H, 0.3, "folha", "folha", aro_h=0.15, aro_x=0.04)
    meios = [195.0, 281.0, 371.0, 97.0]
    faixas = [(161.0, 236.0), (236.0, 326.0), (326.0, 416.0), (56.0, 131.0)]
    for (f0, f1), me in zip(faixas, meios):
        mureta(m, 2.6, f0, me - 11.0, 0.0, H, esp=0.3, aro_h=0.15, aro_x=0.04, corpo="folha", aro="folha")
        mureta(m, 2.6, me + 11.0, f1, 0.0, H, esp=0.3, aro_h=0.15, aro_x=0.04, corpo="folha", aro="folha")
    rel["patio_sebes"] = grava_glb(out / "patio_sebes.glb", m, {k: tp[k] for k in ("folha",)}, "patio_sebes")
    # portao de sebe (a sebe que sobe quando o canteiro dorme): 1,05 x 1,15 x 0,3, pivo no centro da base, ao longo de X
    m = Malha()
    muro_reto(m, (-0.525, 0.0), (0.525, 0.0), 0.0, H, 0.3, "folha", "folha", aro_h=0.15, aro_x=0.04)
    rel["patio_sebe_portao"] = grava_glb(out / "patio_sebe_portao.glb", m, {"folha": tp["folha"]}, "patio_sebe_portao")
    # canteiros: borda de pedra baixa (0,25 m) e terra; entre a sebe de dentro (r 2,6) e a de fora (r 4,45)
    m = Malha()
    for (f0, f1) in faixas:
        a0, a1 = f0 + 4.0, f1 - 4.0
        cond = (lambda aa, bb: (lambda r, t: aa <= (t if t >= aa - 1e-6 else t + 360.0) <= bb))(a0, a1)
        laje(m, cond, 2.85, 4.25, 0.12, 0.12, dr=0.05, da=0.5, amax=3.0, mat_topo="terra", mat_lado="parede")
        mureta(m, 2.8, a0, a1, 0.0, 0.25, esp=0.12, aro_h=0.06, aro_x=0.02)
        mureta(m, 4.3, a0, a1, 0.0, 0.25, esp=0.12, aro_h=0.06, aro_x=0.02)
        for aa in (a0, a1):
            pa, pb = _pol2(2.86, aa), _pol2(4.24, aa)
            muro_reto(m, pa, pb, 0.0, 0.25, 0.12, "parede", "aro", aro_h=0.06, aro_x=0.02)
    rel["patio_canteiros"] = grava_glb(out / "patio_canteiros.glb", m, {k: tp[k] for k in ("terra", "parede", "aro")},
                                       "patio_canteiros")
    # chao do patio (mundo): terra; caminho de lajota da porta (0; 4,8) ao anel em volta do relogio, e o anel r 1,3..2,5
    cx, cz = 0.0, 11.0

    def cond_chao(x, z):
        r = math.hypot(x - cx, z - cz)
        if 1.3 <= r <= 2.5:
            return 0
        if abs(x) <= 0.65 and z <= cz - 2.3:
            return 0
        return 1
    m = Malha()
    laje_xy(m, cond_chao, -5.2, 5.2, 4.8, 16.2, 0.0, 0.2, d=0.1)
    rel["patio_chao"] = grava_glb(out / "patio_chao.glb", m, {k: tp[k] for k in ("lajota", "terra", "parede")}, "patio_chao")
    return rel


def escada(m, sobe, degraus, arco_g=22.5, r0=3.55, r1=4.45):
    """Degraus macicos do pe do modulo (y 0) ate o piso, mureta de pedra (r 3,35..3,55) que acompanha cada degrau
    com 1,0 m acima do piso e o aro claro no topo."""
    alt = sobe / degraus
    for k in range(degraus):
        a0, a1 = arco_g * k / degraus, arco_g * (k + 1) / degraus
        topo = alt * (k + 1)
        cond = (lambda aa, bb: (lambda r, t: aa <= _t(t) <= bb))(a0, a1)
        laje(m, cond, r0, r1, topo, topo, dr=0.9, da=0.25, amax=3.0)
        mureta(m, 3.45, a0, a1, 0.0, topo + 1.0, esp=0.2)


if __name__ == "__main__":
    main()
