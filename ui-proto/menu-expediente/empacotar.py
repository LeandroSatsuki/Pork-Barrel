"""Empacota o estudo para leitura offline no cartão do Mr. Mak."""
import base64
import json
import mimetypes
import re
from pathlib import Path

ORIGEM = Path(__file__).resolve().parent
WORKSPACE = ORIGEM.parents[3] / "workspace"


def dados(caminho):
    arq = ORIGEM / caminho
    tipo = "font/ttf" if arq.suffix == ".ttf" else mimetypes.guess_type(arq)[0]
    return "data:" + tipo + ";base64," + base64.b64encode(arq.read_bytes()).decode()


def montar():
    texto = (ORIGEM / "index.html").read_text(encoding="utf-8")
    css = (ORIGEM / "expediente.css").read_text(encoding="utf-8")
    css = re.sub(r'url\("([^"]+)"\)', lambda m: 'url("' + dados(m[1]) + '")', css)
    texto = texto.replace('<link rel="stylesheet" href="expediente.css">', "<style>" + css + "</style>")
    texto = re.sub(r'src="(arte/[^"]+)"', lambda m: 'src="' + dados(m[1]) + '"', texto)
    texto = re.sub(r'<script src="([\w.-]+)"></script>',
                   lambda m: "<script>" + (ORIGEM / m[1]).read_text(encoding="utf-8") + "</script>", texto)
    licencas = (ORIGEM.parent / "menu-principal-r2" / "arte").glob("OFL-*.txt")
    for arq in licencas:
        texto = texto.replace("</body>", '<script type="text/plain">' + arq.read_text(encoding="utf-8") + "</script></body>")
    return texto


def atualizar_cartao():
    registro = WORKSPACE / "workspace.json"
    original = registro.read_bytes()
    config = json.loads(original.decode("utf-8-sig"))
    projeto = next(e for e in config["entities"] if e["id"] == "frame-and-deny-jam")
    nome = "menu-expediente.html"
    arquivo = WORKSPACE / projeto["folder"] / nome
    arquivo.write_text(montar(), encoding="utf-8")
    outros = [item for item in projeto["steps"] if item["path"] != nome]
    for item in outros:
        if item["path"] == "menu-principal-r2.html":
            item["name"] = "Arquivo · menu com retrato do Barão"
    projeto["steps"] = [{"name": "Mesa do perito · menu de expediente", "path": nome}, *outros]
    projeto["defaultStep"] = 0
    projeto["updated"] = "2026-11-27"
    if registro.read_bytes() != original:
        raise RuntimeError("O cartão mudou durante a leitura. Reabra o registro.")
    novo = registro.with_suffix(".menu-expediente.tmp")
    novo.write_text(json.dumps(config, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    novo.replace(registro)
    print(arquivo)


if __name__ == "__main__":
    atualizar_cartao()
