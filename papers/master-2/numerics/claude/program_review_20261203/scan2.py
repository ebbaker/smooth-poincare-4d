#!/usr/bin/env python3
"""Robustness runs for candidate A4 and a wider list of rings (reviewer's probe, Claude, 3 Dec 2026)."""
import math, sys, json
from wirt import *
from scan import Lpt, check_ring, gap_text

def diag(p, q, ext, w, flip=False, n=1600):
    return base_diagram(rings=[ring(p, q, width=w, ext=ext, flip=flip, n=n)])

VAR = {
 "A4_v0":        (Lpt(180), (-1.0, 0.0), 0.18, 0.10, False),
 "A4_v0_flip":   (Lpt(180), (-1.0, 0.0), 0.18, 0.10, True),
 "A4_up":        (Lpt(160), (-1.0, 0.55), 0.15, 0.08, False),
 "A4_down":      (Lpt(200), (-1.0, -0.55), 0.15, 0.08, False),
 "A4_thin":      (Lpt(180), (-1.0, 0.0), 0.10, 0.04, False),
 # further adjacencies of L with the singular strands
 "B1_outL_topleft_minus":  (Lpt(130), (-1.0, 1.35), 0.12, 0.05, False),
 "B2_outL_botleft_minus":  (Lpt(230), (-1.0, -1.35), 0.12, 0.05, False),
 "A9b_out_right_plusbot":  (Lpt(-70), (1.0, -2.0), 0.10, 0.03, False),
 "A10b_out_right_plustop": (Lpt(70), (1.0, 2.0), 0.10, 0.03, False),
}
if __name__ == "__main__":
    which = sys.argv[1:] or list(VAR)
    for name in which:
        p, q, ext, w, flip = VAR[name]
        D = diag(p, q, ext, w, flip)
        cnt = check_ring(D)
        ok = (len(cnt) == 2 and "L" in cnt and all(sorted(v) == ['ring_over', 'ring_under'] for v in cnt.values()))
        print("#", name, cnt, "OK" if ok else "REJECT")
        if not ok: continue
        txt = gap_text(D, [2, -2], list(range(-8, 9, 2)), 60000, name)
        open("generated/var_%s.g" % name, "w").write(txt + "\nQUIT;\n")
