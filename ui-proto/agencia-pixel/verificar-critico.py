"""Contraprovas do crítico, usando a matriz e a capa anteriores como casos fixos."""
from pathlib import Path

import numpy as np
from PIL import Image


PROTOS = Path(__file__).resolve().parents[1]


def matriz_binaria():
    matriz = Image.open(PROTOS / "menu-setores/arte/matriz.png").convert("RGB")
    # PNG de referência tem tinta escura sobre fundo claro.
    return np.array(matriz.getchannel("G")) < 140


def teste_marca():
    matriz = matriz_binaria()
    casos = [
        ("Face frontal basculada pelo eixo horizontal", np.flipud(matriz), True),
        ("Mesma pose com espelho lateral", np.fliplr(matriz), False),
        ("Mesma pose com giro de meia-volta", np.rot90(matriz, 2), False),
        ("Mesma pose com matriz positiva", matriz, False),
    ]
    for nome, face_observada, esperado in casos:
        # No contato, desfazer a basculação transversal restaura a impressão.
        impressao = np.flipud(face_observada)
        igual = np.array_equal(impressao, matriz)
        assert igual == esperado, nome
        print(f"{nome}: {'combina' if igual else 'diverge'}")


def medir_superficie(nome, arquivo, origem):
    src = Image.open(PROTOS / arquivo).convert("RGB")
    quadro = np.asarray(src.resize((640, 360), Image.Resampling.NEAREST), dtype=int)
    x, y = origem
    amostra = quadro[y:y + 48, x:x + 64]
    diferenca = np.abs(amostra[:, 1:] - amostra[:, :-1]).max(axis=2)
    print(f"{nome}: {100 * np.mean(diferenca <= 4):.1f}% de vizinhos semelhantes")


if __name__ == "__main__":
    teste_marca()
    medir_superficie("Madeira da Forja", "menu-principal-r2/arte/forja-godot.png", (414, 102))
    medir_superficie("Madeira do cabo UI10", "menu-setores/arte/carimbo.webp", (468, 20))
    medir_superficie("Papel UI10", "menu-setores/arte/carimbo.webp", (557, 278))
    medir_superficie("Madeira do cabo UI11", "agencia-pixel/arte/capa.webp", (395, 30))
    medir_superficie("Papel UI11", "agencia-pixel/arte/capa.webp", (558, 269))
