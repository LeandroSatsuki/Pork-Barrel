"""Publica a agência como um único HTML offline no card Pork Barrel."""
import base64
import json
import re
from pathlib import Path

ORIGEM = Path(__file__).resolve().parent
WORKSPACE = ORIGEM.parents[3] / "workspace"


def uri(caminho):
    tipo = {".ttf": "font/ttf", ".png": "image/png", ".webp": "image/webp"}[caminho.suffix]
    return "data:" + tipo + ";base64," + base64.b64encode(caminho.read_bytes()).decode()


def montar():
    pagina = (ORIGEM / "index.html").read_text(encoding="utf-8")

    def estilo(match):
        css = (ORIGEM / match[1]).read_text(encoding="utf-8")
        css = re.sub(r'url\("(arte/[^"]+)"\)', lambda m: 'url("' + uri(ORIGEM / m[1]) + '")', css)
        return "<style>" + css + "</style>"

    pagina = re.sub(r'<link rel="stylesheet" href="([^"]+)">', estilo, pagina)
    pagina = re.sub(r'src="(arte/[^"]+)"', lambda m: 'src="' + uri(ORIGEM / m[1]) + '"', pagina)
    pagina = re.sub(r'<script src="([^"]+)"></script>', lambda m: "<script>" +
                    (ORIGEM / m[1]).read_text(encoding="utf-8") + "</script>", pagina)
    fixos = {"instrumento.webp","pasta.webp","titulo.png","capa.webp","reparticao.webp","acao-ajustes.png","acao-jogar.png","acao-creditos.png","brasao.png"}
    imagens = {f"arte/{p.name}": uri(p) for p in sorted((ORIGEM / "arte").iterdir())
               if p.suffix in (".png", ".webp") and p.name not in fixos and not p.name.startswith("sala-")}
    pagina = pagina.replace("<body>", "<body><script>window.PBAsset=" +
                            json.dumps(imagens, separators=(",", ":")) + "</script>", 1)
    arquivos = list((ORIGEM / "arte").glob("OFL*.txt"))
    licencas = "\n".join(p.read_text(encoding="utf-8") for p in arquivos)
    return pagina.replace("</body>", '<script type="text/plain">' + licencas + "</script></body>")


def publicar():
    registro = WORKSPACE / "workspace.json"
    original = registro.read_bytes()
    dados = json.loads(original.decode("utf-8-sig"))
    projeto = next(p for p in dados["entities"] if p["id"] == "frame-and-deny-jam")
    alvo = WORKSPACE / projeto["folder"] / "agencia-ilustrada.html"
    pagina = montar()
    novo = alvo.with_suffix(".tmp")
    novo.write_text(pagina, encoding="utf-8")
    novo.replace(alvo)
    passos = [p for p in projeto["steps"] if p["path"] != alvo.name]
    for passo in passos:
        if passo["path"] == "agencia-pixel.html":
            passo["name"] = "Arquivo · agência de UI11"
    projeto["steps"] = [{"name": "Repartição · salas e contratos ilustrados", "path": alvo.name}, *passos]
    projeto["defaultStep"] = 0
    projeto["updated"] = "2026-11-27"
    if registro.read_bytes() != original:
        raise RuntimeError("O índice de cards mudou durante o empacotamento.")
    novo = registro.with_suffix(".agencia-ilustrada.tmp")
    novo.write_text(json.dumps(dados, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    novo.replace(registro)
    print(alvo)


if __name__ == "__main__":
    publicar()
