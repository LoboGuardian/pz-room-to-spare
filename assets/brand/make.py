#!/usr/bin/env python3
"""Writes the logo files. Standard library only: python3 assets/brand/make.py

The mark is a box with things at the bottom and room left above them.
"""
import pathlib
import struct
import zlib

ROOT = pathlib.Path(__file__).resolve().parents[2]
BG, LINE = "#1b1b1d", "#e8e4d8"
WOOD, WOOD_TOP = "#a9743f", "#d29a5c"
CANVAS, CANVAS_TOP = "#5f7d4a", "#7a9c60"
GREEN, AMBER = "#4cc457", "#f0ad29"

# x, y, width, height, color on a 32 by 32 grid
MARK = [
    (5, 4, 2, 24, LINE), (25, 4, 2, 24, LINE), (5, 26, 22, 2, LINE),
    (8, 19, 8, 6, WOOD), (8, 19, 8, 1, WOOD_TOP),
    (17, 19, 7, 6, CANVAS), (17, 19, 7, 1, CANVAS_TOP),
    (10, 13, 9, 5, WOOD_TOP), (20, 15, 4, 3, AMBER),
    *((x, 8, 2, 1, GREEN) for x in range(8, 23, 4)),
]


def svg():
    rects = "".join(
        f'<rect x="{x}" y="{y}" width="{w}" height="{h}" fill="{c}"/>'
        for x, y, w, h, c in [(0, 0, 32, 32, BG), *MARK])
    return ('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 32 32" '
            f'shape-rendering="crispEdges">{rects}</svg>\n')


def png(scale):
    grid = [[BG] * 32 for _ in range(32)]
    for x, y, w, h, color in MARK:
        for row in grid[y:y + h]:
            row[x:x + w] = [color] * w
    rows = b"".join(
        (b"\0" + b"".join(bytes.fromhex(c[1:]) * scale for c in row)) * scale
        for row in grid)

    def chunk(kind, data):
        return (struct.pack(">I", len(data)) + kind + data
                + struct.pack(">I", zlib.crc32(kind + data)))

    header = struct.pack(">IIBBBBB", 32 * scale, 32 * scale, 8, 2, 0, 0, 0)
    return (b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", header)
            + chunk(b"IDAT", zlib.compress(rows, 9)) + chunk(b"IEND", b""))


if __name__ == "__main__":
    (ROOT / "assets/brand/icon.svg").write_text(svg())
    (ROOT / "workshop/preview.png").write_bytes(png(8))
    (ROOT / "mod/RoomToSpare/42/poster.png").write_bytes(png(16))
    (ROOT / "mod/RoomToSpare/42/icon.png").write_bytes(png(2))
