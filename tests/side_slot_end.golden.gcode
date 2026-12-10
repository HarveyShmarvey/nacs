%
(nacs — nacs output)
(tool T3 dia 3.000 -> comp register D3)
G21
G90 G54 G17
M06 T3
M03 S6000.000
M08
G00 G43 H3 Z25.000
(--- pocket clear: Notch with T3 ---)
(open edges: 1 of 4 — entered from air)
(level z-2.000)
(pattern: zigzag along X, 6 passes at 1.000, then 1 shore pass along what stands)
(rows entered from given air: the earlier program)
(direction: the rows run both ways, climb and conventional by turns; the passes along the walls climb)
G00 Z25.000
(plunge: in the air the earlier program left)
G00 X21.500 Y47.500
G00 Z5.000
G01 Z-2.000 F150.000
G01 X13.500 Y47.500 F400.000
G01 X13.500 Y48.500
G01 X21.500 Y48.500
G01 X21.500 Y49.500
G01 X13.500 Y49.500
G01 X13.500 Y50.500
G01 X21.500 Y50.500
G01 X21.500 Y51.500
G01 X13.500 Y51.500
G01 X13.500 Y52.500
G01 X21.500 Y52.500
G00 Z5.000
(plunge: at the lead's start, beside floor the rows cut)
G00 X21.500 Y52.500
G01 Z-2.000 F150.000
G01 X20.000 Y52.500 F400.000
G01 X19.900 Y52.500
G01 X13.500 Y52.500
G01 X13.500 Y47.500
G01 X19.900 Y47.500
G01 X20.000 Y47.500
G01 X21.500 Y47.500
G00 Z5.000
G00 Z25.000
(level z-4.000)
(pattern: zigzag along X, 6 passes at 1.000, then 1 shore pass along what stands)
(rows entered from given air: the earlier program)
G00 Z25.000
(plunge: in the air the earlier program left)
G00 X21.500 Y47.500
G00 Z5.000
G01 Z-4.000 F150.000
G01 X13.500 Y47.500 F400.000
G01 X13.500 Y48.500
G01 X21.500 Y48.500
G01 X21.500 Y49.500
G01 X13.500 Y49.500
G01 X13.500 Y50.500
G01 X21.500 Y50.500
G01 X21.500 Y51.500
G01 X13.500 Y51.500
G01 X13.500 Y52.500
G01 X21.500 Y52.500
G00 Z5.000
(plunge: at the lead's start, beside floor the rows cut)
G00 X21.500 Y52.500
G01 Z-4.000 F150.000
G01 X20.000 Y52.500 F400.000
G01 X19.900 Y52.500
G01 X13.500 Y52.500
G01 X13.500 Y47.500
G01 X19.900 Y47.500
G01 X20.000 Y47.500
G01 X21.500 Y47.500
G00 Z5.000
G00 Z25.000
(--- side contour (engine): Notch with T3 ---)
(direction: climb — the material on the tool's right under M03)
(wall 1 of 1: 3 edges, open at both ends)
(lead: 3.000mm along the path's own line, back from its start, in air)
G00 Z25.000
G00 X23.000 Y52.500
G00 Z5.000
G01 Z-4.000 F150.000
G01 X20.000 Y52.500 F400.000
G01 X13.500 Y52.500
G01 X13.500 Y47.500
G01 X20.000 Y47.500
G01 X23.000 Y47.500
G00 Z25.000
M09
M05
G00 Z25.000
M30
%
