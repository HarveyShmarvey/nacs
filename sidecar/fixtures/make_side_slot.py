#!/usr/bin/env python3
"""Generate tests/fixtures/side_slot.step — a block with a step down one end
and a slot in that end's side face (ROADMAP item 9).

The slot cannot be cut from above: it is a second setup, the block stood on
its side (`--up x-`), given from the program that cut the step.

  block  60 x 40 x 30, its top at z=0, corner at the origin
  step   x 0..20, 10 deep from the top
  slot   in the x=0 face under the step: 4 wide (y 18..22), 3 deep,
         from z=-22 up into the step's floor at z=-10

Expected faces: block 6 + step 2 + slot 3 (two walls, floor, end) + 1 = 12.

Run from the repo root:

  sidecar/.venv/Scripts/python.exe sidecar/fixtures/make_side_slot.py
"""

import sys
from pathlib import Path

import cadquery as cq

EXPECTED_FACES = 12
OUT = Path(__file__).resolve().parents[2] / "tests" / "fixtures" / "side_slot.step"


def build():
    block = cq.Workplane("XY", origin=(0, 0, -30)).box(60, 40, 30, centered=False)
    step = cq.Workplane("XY", origin=(0, 0, -10)).box(20, 40, 10, centered=False)
    slot = cq.Workplane("XY", origin=(0, 18, -22)).box(3, 4, 12, centered=False)
    return block.cut(step).cut(slot)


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
