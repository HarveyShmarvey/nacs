#!/usr/bin/env python3
"""Generate tests/fixtures/spoke_disc.step — a disc whose top is four pockets
running out to the rim, a cross of ribs left standing between them.

The rim is one full-revolution wall from the bottom to the top, so it
proposes as a round boss, and every pocket is open along it. Imported with
an allowance the blank stands outside the rim, and the pockets' open edges
have to be drawn past the BLANK, not just past the rim: a pocket that
crosses the rim's wall and stops inside the stock is a straddle the engine
refuses (the user's ribbed disc, 2026-12-12).

  disc     r 50, 0..20
  pockets  four, 8 deep, one in each quadrant, leaving ribs 6 wide along
           x and y, each open along the rim

Expected faces: bottom, rim, top (the cross) + 4 x (floor, 2 walls) = 15.

Run from the repo root:

  sidecar/.venv/Scripts/python.exe sidecar/fixtures/make_spoke_disc.py
"""

import sys
from pathlib import Path

import cadquery as cq

EXPECTED_FACES = 15
OUT = Path(__file__).resolve().parents[2] / "tests" / "fixtures" / "spoke_disc.step"


def build():
    disc = cq.Workplane("XY").circle(50).extrude(20)
    for sx in (1, -1):
        for sy in (1, -1):
            disc = disc.cut(cq.Workplane("XY", origin=(sx * 33, sy * 33, 12))
                            .box(60, 60, 10, centered=(True, True, False)))
    return disc


def main():
    solid = build()
    n = len(solid.val().Faces())
    if n != EXPECTED_FACES:
        sys.exit(f"error: fixture has {n} faces, expected {EXPECTED_FACES} — "
                 "the geometry (or the kernel's face merging) changed")
    OUT.parent.mkdir(parents=True, exist_ok=True)
    cq.exporters.export(solid, str(OUT))
    print(f"wrote {OUT} ({n} faces)")


if __name__ == "__main__":
    main()
