#!/usr/bin/env python3
"""Writes the README art: python3 assets/brand/art.py

Drawings, not game screenshots. Standard library only.
"""
from make import (AMBER, BG, CANVAS, CANVAS_TOP, GREEN, LINE, MARK, ROOT,
                  WOOD, WOOD_TOP)

RED, DARK, PANEL, MUTED = "#e0453a", "#0c0c0d", "#2a2a2e", "#a5a29a"
FONT = {  # 5 by 7 letters, one string per row
    "R": "1111. 1...1 1...1 1111. 1.1.. 1..1. 1...1",
    "O": ".111. 1...1 1...1 1...1 1...1 1...1 .111.",
    "M": "1...1 11.11 1.1.1 1.1.1 1...1 1...1 1...1",
    "T": "11111 ..1.. ..1.. ..1.. ..1.. ..1.. ..1..",
    "S": ".1111 1.... 1.... .111. ....1 ....1 1111.",
    "P": "1111. 1...1 1...1 1111. 1.... 1.... 1....",
    "A": ".111. 1...1 1...1 11111 1...1 1...1 1...1",
    "E": "11111 1.... 1.... 1111. 1.... 1.... 11111",
}
# name: (share full, shapes on a 16 by 16 grid)
CONTAINERS = {
    "Crate": (0.35, [(2, 4, 12, 10, WOOD), (2, 4, 12, 2, WOOD_TOP),
                     (4, 8, 8, 1, DARK), (4, 11, 8, 1, DARK)]),
    "Shelf": (0.60, [(2, 1, 12, 14, WOOD), (3, 2, 10, 5, DARK),
                     (3, 8, 10, 6, DARK), (4, 4, 3, 3, AMBER),
                     (8, 3, 2, 4, CANVAS_TOP), (5, 11, 6, 3, WOOD_TOP)]),
    "Fridge": (0.82, [(3, 1, 10, 14, LINE), (3, 6, 10, 1, MUTED),
                      (11, 3, 1, 2, DARK), (11, 8, 1, 3, DARK)]),
    "Bag": (0.97, [(6, 1, 4, 3, DARK), (3, 3, 10, 12, CANVAS),
                   (3, 3, 10, 2, CANVAS_TOP), (5, 9, 6, 4, CANVAS_TOP),
                   (7, 8, 2, 2, AMBER)]),
}


def rect(x, y, w, h, color):
    return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" fill="{color}"/>'


def shapes(items, x, y, scale):
    return [rect(x + i * scale, y + j * scale, w * scale, h * scale, c)
            for i, j, w, h, c in items]


def words(text, x, y, scale, color):
    out = []
    for n, letter in enumerate(text):
        for j, row in enumerate(FONT.get(letter, "").split()):
            out += [rect(x + (n * 6 + i) * scale, y + j * scale,
                         scale, scale, color)
                    for i, dot in enumerate(row) if dot == "1"]
    return out


def label(x, y, text, size=14, color=LINE):
    return (f'<text x="{x}" y="{y}" fill="{color}" font-size="{size}" '
            'font-family="system-ui, sans-serif" text-anchor="middle">'
            f'{text}</text>')


def bar(x, y, width, share):
    color = RED if share >= 0.95 else AMBER if share >= 0.75 else GREEN
    return [rect(x, y, width, 10, DARK),
            rect(x + 2, y + 2, round((width - 4) * share), 6, color)]


def save(name, width, height, body):
    (ROOT / "assets/illustrations" / name).write_text(
        f'<svg xmlns="http://www.w3.org/2000/svg" width="{width}" '
        f'height="{height}" viewBox="0 0 {width} {height}" '
        'shape-rendering="crispEdges">\n'
        + "".join([rect(0, 0, width, height, BG), *body]) + "\n</svg>\n")


banner = [*shapes(MARK, 36, 16, 5), *words("ROOM TO SPARE", 230, 62, 7, LINE),
          *bar(230, 130, 539, 0.68),
          label(499, 165, "See how full it is without clicking each one", 17,
                MUTED)]
save("banner.svg", 800, 192, banner)

cards = []
for n, (name, (share, art)) in enumerate(CONTAINERS.items()):
    x = 24 + n * 192
    cards += [rect(x, 20, 176, 176, PANEL), *shapes(art, x + 40, 34, 6),
              *bar(x + 20, 144, 136, share),
              label(x + 88, 178, f"{name} · {round(share * 100)}%")]
cards.append(label(400, 224, "Illustration, not a game screenshot", 12, MUTED))
save("bars.svg", 800, 240, cards)
