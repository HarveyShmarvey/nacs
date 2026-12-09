%
(nacs — nacs output)
(tool T3 dia 3.000 -> comp register D3)
G21
G90 G54 G17
M06 T3
M03 S6000.000
M08
G00 G43 H3 Z25.000
(--- pocket clear: Slot with T3 ---)
(open edges: 1 of 4 — entered from air)
(entered from given air: the earlier program)
(direction: climb — the material on the tool's right under M03)
G00 Z25.000
(level z-1.500 — 1 pass)
(lead: from the air at (21.500, 19.500), 0.000mm to the loop)
G00 X21.500 Y19.500
G00 Z5.000
G01 Z-1.500 F150.000
G01 X21.500 Y19.500 F400.000
G01 X21.500 Y20.500
G01 X20.000 Y20.500
G01 X19.900 Y20.500
G01 X9.500 Y20.500
G01 X9.500 Y19.500
G01 X19.900 Y19.500
G01 X20.000 Y19.500
G01 X21.500 Y19.500
G00 Z5.000
(level z-3.000 — 1 pass)
(lead: from the air at (21.500, 19.500), 0.000mm to the loop)
G00 X21.500 Y19.500
G00 Z5.000
G01 Z-3.000 F150.000
G01 X21.500 Y19.500 F400.000
G01 X21.500 Y20.500
G01 X20.000 Y20.500
G01 X19.900 Y20.500
G01 X9.500 Y20.500
G01 X9.500 Y19.500
G01 X19.900 Y19.500
G01 X20.000 Y19.500
G01 X21.500 Y19.500
G00 Z5.000
G00 Z25.000
(--- side contour (engine): Slot with T3 ---)
(direction: climb — the material on the tool's right under M03)
(wall 1 of 1: 3 edges, open at both ends)
(lead: 3.000mm along the path's own line, back from its start, in air)
G00 Z25.000
G00 X23.000 Y20.500
G00 Z5.000
G01 Z-3.000 F150.000
G01 X20.000 Y20.500 F400.000
G01 X9.500 Y20.500
G01 X9.500 Y19.500
G01 X20.000 Y19.500
G01 X23.000 Y19.500
G00 Z25.000
M09
M05
G00 Z25.000
M30
%
